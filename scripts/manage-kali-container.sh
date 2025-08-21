#!/bin/bash
# Kali Container Management Script with CVE Hunting Persistence

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
COMPOSE_FILE="/Users/kali/Kalis-Kali/docker-compose.yml"
PERSISTENT_DIR="/Users/kali/Kalis-Kali/docs/cve-hunting-persistent"

# Functions
check_persistence() {
    echo -e "${BLUE}[*] Checking CVE hunting persistence...${NC}"
    
    if [ ! -d "$PERSISTENT_DIR/CVE-hunting" ]; then
        echo -e "${YELLOW}[!] Persistent directory not found. Creating...${NC}"
        mkdir -p "$PERSISTENT_DIR/CVE-hunting"
        
        # Initialize with guide structure if empty
        mkdir -p "$PERSISTENT_DIR/CVE-hunting/"{CVE-Hunter-Guide,recon,exploits,tools,reports,notes}
        echo -e "${GREEN}[+] Persistent directory created${NC}"
    else
        echo -e "${GREEN}[+] Persistent directory exists${NC}"
        echo -e "${BLUE}[*] Contents:${NC}"
        ls -la "$PERSISTENT_DIR/CVE-hunting/" | head -10
    fi
}

start_container() {
    echo -e "${BLUE}[*] Starting Kali container with persistence...${NC}"
    
    # Check persistence first
    check_persistence
    
    # Start container with docker-compose
    cd /Users/kali/Kalis-Kali
    docker-compose up -d kali
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}[+] Container started successfully${NC}"
        echo -e "${GREEN}[+] CVE hunting files mounted at: /home/kali/CVE-hunting${NC}"
        
        # Verify mount
        echo -e "${BLUE}[*] Verifying mount...${NC}"
        docker exec kali-workspace ls -la /home/kali/CVE-hunting | head -5
    else
        echo -e "${RED}[-] Failed to start container${NC}"
        exit 1
    fi
}

stop_container() {
    echo -e "${BLUE}[*] Stopping Kali container...${NC}"
    docker-compose -f "$COMPOSE_FILE" stop kali
    echo -e "${GREEN}[+] Container stopped. CVE hunting data preserved in: $PERSISTENT_DIR${NC}"
}

restart_container() {
    echo -e "${BLUE}[*] Restarting Kali container...${NC}"
    stop_container
    sleep 2
    start_container
}

backup_cve_data() {
    echo -e "${BLUE}[*] Backing up CVE hunting data...${NC}"
    
    BACKUP_NAME="cve-hunting-backup-$(date +%Y%m%d-%H%M%S).tar.gz"
    BACKUP_PATH="/Users/kali/Kalis-Kali/backups/$BACKUP_NAME"
    
    mkdir -p /Users/kali/Kalis-Kali/backups
    tar -czf "$BACKUP_PATH" -C "$PERSISTENT_DIR" CVE-hunting/
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}[+] Backup created: $BACKUP_PATH${NC}"
        echo -e "${BLUE}[*] Backup size: $(du -h $BACKUP_PATH | cut -f1)${NC}"
    else
        echo -e "${RED}[-] Backup failed${NC}"
    fi
}

restore_backup() {
    echo -e "${BLUE}[*] Available backups:${NC}"
    ls -lh /Users/kali/Kalis-Kali/backups/*.tar.gz 2>/dev/null
    
    echo -e "${YELLOW}Enter backup filename to restore:${NC}"
    read BACKUP_FILE
    
    if [ -f "/Users/kali/Kalis-Kali/backups/$BACKUP_FILE" ]; then
        echo -e "${YELLOW}[!] This will overwrite current CVE hunting data. Continue? (y/n)${NC}"
        read CONFIRM
        
        if [ "$CONFIRM" = "y" ]; then
            rm -rf "$PERSISTENT_DIR/CVE-hunting"
            tar -xzf "/Users/kali/Kalis-Kali/backups/$BACKUP_FILE" -C "$PERSISTENT_DIR"
            echo -e "${GREEN}[+] Backup restored${NC}"
        fi
    else
        echo -e "${RED}[-] Backup file not found${NC}"
    fi
}

shell_access() {
    echo -e "${BLUE}[*] Accessing Kali container shell...${NC}"
    echo -e "${YELLOW}[*] CVE hunting files at: /home/kali/CVE-hunting${NC}"
    docker exec -it kali-workspace /bin/bash
}

status() {
    echo -e "${BLUE}[*] Container Status:${NC}"
    docker ps --filter "name=kali-workspace" --format "table {{.Names}}\t{{.Status}}\t{{.Mounts}}"
    
    echo -e "\n${BLUE}[*] Persistent Directory Status:${NC}"
    if [ -d "$PERSISTENT_DIR/CVE-hunting" ]; then
        echo -e "${GREEN}[+] Persistent directory exists${NC}"
        echo -e "    Size: $(du -sh $PERSISTENT_DIR/CVE-hunting | cut -f1)"
        echo -e "    Files: $(find $PERSISTENT_DIR/CVE-hunting -type f | wc -l)"
        echo -e "    Directories: $(find $PERSISTENT_DIR/CVE-hunting -type d | wc -l)"
    else
        echo -e "${RED}[-] Persistent directory not found${NC}"
    fi
    
    echo -e "\n${BLUE}[*] Mount Points:${NC}"
    docker inspect kali-workspace 2>/dev/null | jq -r '.[0].Mounts[] | select(.Destination | contains("CVE")) | "\(.Source) -> \(.Destination)"'
}

sync_guides() {
    echo -e "${BLUE}[*] Syncing CVE Hunter guides from repository...${NC}"
    
    # Copy guides from docs to persistent directory
    if [ -d "/Users/kali/Kalis-Kali/docs/CVE-Hunter-Guide" ]; then
        cp -r /Users/kali/Kalis-Kali/docs/CVE-Hunter-Guide/* "$PERSISTENT_DIR/CVE-hunting/CVE-Hunter-Guide/" 2>/dev/null
        echo -e "${GREEN}[+] Guides synced${NC}"
    fi
    
    if [ -f "/Users/kali/Kalis-Kali/docs/CVE-Hunter/Kalis-CVE-Hunting-Guide.md" ]; then
        cp /Users/kali/Kalis-Kali/docs/CVE-Hunter/Kalis-CVE-Hunting-Guide.md "$PERSISTENT_DIR/CVE-hunting/"
        echo -e "${GREEN}[+] Main guide synced${NC}"
    fi
}

# Main menu
case "$1" in
    start)
        start_container
        ;;
    stop)
        stop_container
        ;;
    restart)
        restart_container
        ;;
    backup)
        backup_cve_data
        ;;
    restore)
        restore_backup
        ;;
    shell)
        shell_access
        ;;
    status)
        status
        ;;
    sync)
        sync_guides
        ;;
    *)
        echo -e "${GREEN}Kali Container Management - CVE Hunting Edition${NC}"
        echo -e "${BLUE}Usage: $0 {start|stop|restart|backup|restore|shell|status|sync}${NC}"
        echo ""
        echo "Commands:"
        echo "  start    - Start container with CVE hunting persistence"
        echo "  stop     - Stop container (data persists)"
        echo "  restart  - Restart container"
        echo "  backup   - Backup CVE hunting data"
        echo "  restore  - Restore from backup"
        echo "  shell    - Access container shell"
        echo "  status   - Show container and persistence status"
        echo "  sync     - Sync guides from repository to persistent storage"
        echo ""
        echo -e "${YELLOW}Persistent CVE data location: $PERSISTENT_DIR${NC}"
        exit 1
        ;;
esac