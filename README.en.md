craft-repo

craft-repo is an automated, multi-platform package distribution repository for NoteCraft (and future applications from the open-source Craft ecosystem).
This project provides ready-to-install, cryptographically signed packages across APT (.deb), DNF/YUM (.rpm), Homebrew (macOS), and F-Droid (Android)—bridging the gap between upstream source releases and everyday package managers.

Why This Repository Exists

While NoteCraft is built in pure Rust for high performance and low resource usage, upstream prebuilt binaries default exclusively to modern graphics APIs (wgpu over Metal/Vulkan). On older or budget hardware—such as legacy Intel Macs, ARM single-board computers (e.g., Amlogic S905X / Mali-450), and entry-level Android tablets with PowerVR GPUs—this often causes startup crashes (DeviceLost / surface creation failures).
CraftRepo solves this by building and distributing two parallel variants:
1. Standard (notecraft): Upstream default configuration (wgpu) for modern GPUs.
2. Legacy OpenGL / GLES (notecraft-glow): Patched to use eframe's glow backend, enabling native hardware acceleration on older Intel, Mali, and PowerVR graphics hardware.

Project Status & Roadmap

This repository is currently in active setup and validation.
• [x] Local Proof of Concept: Validated glow OpenGL/GLES rendering patches on macOS (x86_64 Intel) and Android (aarch64 PowerVR).
• [x] Cross-Device Sync Workflow: Verified real-time folder synchronization across desktop and mobile clients.
• [ ] CI/CD Build Matrix: Automate multi-architecture builds (amd64 and arm64) via GitHub Actions.
• [ ] Repository Signing & Publishing: Deploy GPG-signed APT, DNF, Homebrew Tap, and F-Droid repositories via GitHub Pages.
• [ ] Suite Expansion: Extend automated packaging to sibling Rust apps (such as PubCraft and WordCraft).

Planned Installation Methods (Coming Soon)

Once the initial CI/CD pipeline is live, packages will be available directly through native package managers:
• Debian / Ubuntu / Linux Mint (APT): sudo apt install notecraft or sudo apt install notecraft-glow
• Fedora / RHEL (DNF): sudo dnf install notecraft or sudo dnf install notecraft-glow
• macOS (Homebrew): brew tap <your-username>/craftrepo && brew install notecraft-glow
• Android (F-Droid): Direct APK updates via a self-hosted F-Droid repository index.

Disclaimer

This is an independent, community-maintained packaging project and is not officially affiliated with or endorsed by AlienTech Software or ArtCraft. All upstream source code belongs to its respective authors under the MIT / Apache-2.0 licenses.
