# Documentation

**Version:** 0.5-alpha  
**Status:** Work in progress, like everything else around here

This is the documentation for my Kali Linux Docker Desktop setup. It's organized the way my brain works, which means it might actually make sense to you too.

## Start Here (No, Really)

```bash
# One command to rule them all
./start.sh
```

That's it. If it doesn't work, check out [Getting Started](getting-started/README.md). If it still doesn't work, welcome to my world - time to debug.

**First time here?** → [Getting Started](getting-started/README.md)  
**Something broke?** → [Troubleshooting](troubleshooting/common-issues.md)  
**Want to hunt CVEs?** → [CVE Hunting Guide](CVE-Hunter/Kalis-CVE-Hunting-Guide.md)

## What's Actually In Here

```
docs/
├── CVE-Hunter/              # The CVE hunting obsession starts here
├── CVE-Hunter-Guide/        # When you need the deep dive
├── cve-hunting-persistent/  # Where your findings live
├── getting-started/         # Making things work
├── guides/                  # How to actually use this thing
├── reference/               # When you need specifics
├── troubleshooting/         # Because things break
├── architecture/            # How it all fits together
└── advanced/                # The stuff I probably overcomplicated
```

## Finding What You Need

### "I Want To..." Guide

| I want to... | Go here |
|-------------|---------|
| Hunt for CVEs | [CVE Hunting Guide](CVE-Hunter/Kalis-CVE-Hunting-Guide.md) |
| Just get started | [Getting Started](getting-started/README.md) |
| Launch the desktop | [Quick Start](getting-started/quickstart.md) |
| Run GUI apps | [GUI Applications](guides/gui-applications.md) |
| Use this daily | [Daily Usage](guides/daily-usage.md) |
| Analyze sketchy files | [Malware Analysis](guides/malware-analysis.md) |
| Fix whatever broke | [Common Issues](troubleshooting/common-issues.md) |
| See all the scripts | [Scripts Reference](reference/scripts.md) |
| Browse available tools | [Tools List](reference/tools.md) |

### Based on Your Experience

| Your Level | Start Here | Then Check Out |
|------------|------------|----------------|
| **"What's Docker?"** | [Getting Started](getting-started/README.md) | [Daily Usage](guides/daily-usage.md) |
| **"I've used Kali before"** | [Quick Start](getting-started/quickstart.md) | [Scripts Reference](reference/scripts.md) |
| **"I debug X11 for fun"** | [Scripts Reference](reference/scripts.md) | [System Design](architecture/system-design.md) |

## The Full Documentation Map

### CVE Hunting (The Fun Part)

- [**Master Guide**](CVE-Hunter/Kalis-CVE-Hunting-Guide.md) - Start your journey here
- [**Detailed Guides**](CVE-Hunter-Guide/README.md) - When you need to go deeper
- [**Persistent Workspace**](cve-hunting-persistent/README.md) - Your working directory that survives container restarts

### Getting Things Running

- [**Overview**](getting-started/README.md) - Installation from scratch
- [**Installation**](getting-started/installation.md) - The detailed steps
- [**Quick Start**](getting-started/quickstart.md) - For the impatient (like me)
- [**Docker Auto-Start**](getting-started/docker-autostart.md) - Because manually starting Docker is annoying

### Daily Operations

- [**Daily Usage**](guides/daily-usage.md) - Common tasks and workflows
- [**GUI Applications**](guides/gui-applications.md) - Making X11 behave (mostly)
- [**Malware Analysis**](guides/malware-analysis.md) - Isolated environment for sketchy stuff
- [**GUI Alternatives**](guides/gui-alternatives.md) - When X11 gives up on life

### Technical Reference

- [**Scripts**](reference/scripts.md) - All 15 essential scripts explained
- [**Tools**](reference/tools.md) - The 100+ tools included
- [**Project Structure**](reference/structure.md) - How it's all organized
- [**Quick Reference**](QUICK-REFERENCE.md) - Commands you'll actually use

### When Things Go Wrong

- [**Common Issues**](troubleshooting/common-issues.md) - The usual suspects
- [**Menu Issues**](troubleshooting/menu-issues.md) - Why is the Kali menu broken? (Always)
- [**Security**](troubleshooting/security.md) - Keeping things reasonably secure

### Understanding the System

- [**System Design**](architecture/system-design.md) - The architecture (it made sense at 3 AM)

### The Deep End

- [**Panel Customization**](advanced/panel-customization.md) - Making it pretty
- [**Script Migration**](advanced/script-migration.md) - How I consolidated 52 scripts to 15
- [**Cleanup History**](advanced/cleanup-history.md) - The great simplification
- [**Docs History**](advanced/docs-history.md) - Documentation evolution

## Commands You'll Actually Use

```bash
# The basics
./start.sh                          # Start everything
./scripts/core/stop.sh             # Stop when done

# Getting in
docker exec -it kali-workspace /bin/zsh    # Shell access
./scripts/desktop/launch-app.sh firefox    # Launch apps with GUI

# Maintenance
docker exec kali-workspace /home/kali/scripts/tools/install-core.sh  # Install tools
docker exec kali-workspace /home/kali/scripts/desktop/configure-menu.sh  # Fix menus
```

Need more? Check the [Quick Reference](QUICK-REFERENCE.md).

## Current State of Affairs

What's working:
- **15 essential scripts** (down from 52 - simplification win)
- **100+ security tools** ready to go
- **3 container modes** (standard, malware analysis, isolated)
- **Auto-start Docker** (because who remembers to start Docker?)
- **Smart error detection** (it usually knows what's wrong)

What's quirky:
- X11 forwarding has moods
- Kali menus need occasional percussive maintenance
- Some tools think they're too good for containers

## How Everything Connects

```mermaid
graph LR
    A[You Are Here] --> B[Getting Started]
    B --> C[Daily Guides]
    B --> D[Reference Docs]
    C --> E[Troubleshooting]
    D --> E
    E --> F[Back to Work]
    
    style A fill:#e8f5e9
    style B fill:#fff3e0
    style E fill:#ffebee
```

## Using These Docs Effectively

Real talk about navigating this documentation:

1. **New to this?** Start with [Getting Started](getting-started/README.md) - it's written assuming nothing works
2. **Daily driver?** Bookmark [Quick Reference](QUICK-REFERENCE.md) - all commands, no fluff
3. **Something broke?** Hit [Troubleshooting](troubleshooting/common-issues.md) first - it's probably there
4. **Curious about design?** [Architecture](architecture/system-design.md) explains the madness
5. **History buff?** The Advanced section has all the "why did I do it this way" answers

## Contributing

If you want to improve these docs:

1. Keep filenames lowercase with hyphens (not underscores, I learned)
2. Put files in the right category folder
3. Update links when moving things around
4. Test commands before documenting them (voice of experience)
5. Write like you're explaining to yourself at 2 AM

## Quick Reminder

This whole setup exists because I wanted a consistent Kali environment that:
- Actually works on macOS
- Survives reboots
- Handles GUI applications
- Doesn't require a PhD in X11 forwarding

It mostly does all that now. When it doesn't, that's what the troubleshooting section is for.

---

**Jump to:** [Get Started](getting-started/README.md) | [Commands](QUICK-REFERENCE.md) | [Scripts](reference/scripts.md) | [Fix Problems](troubleshooting/common-issues.md) | [Hunt CVEs](CVE-Hunter/Kalis-CVE-Hunting-Guide.md)