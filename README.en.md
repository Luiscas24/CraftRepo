# CraftRepo (`craft-repo`)

[Español](README.md) | **English** | [Português](README.pt.md)

Automated, cryptographically signed multi-platform repository distributing the open-source **Craft** application suite (built in pure Rust on `egui`/`eframe`) with native support for both modern and legacy hardware via smart GPU auto-detection (**Wgpu** / **Glow**).

---

## Current Status & Testing Matrix

| Platform / Package Manager | Status | Reference Hardware Tested | Technical Notes |
| :--- | :--- | :--- | :--- |
| **Android (F-Droid)** | **Tested & Working** | **Lenovo Tab M10 Plus** (MediaTek Helio P22 / PowerVR GE8320) | Signed index (`index-v1` + `index-v2`), direct `HTTP 200` download, and automatic fallback to **Glow (OpenGL ES)**. |
| **Linux (APT / `.deb`)** | **In Testing** | **MacBook Pro A1278 (Mid 2012)** — Linux Mint (Intel HD Graphics 4000) | GPG-signed `.deb` package with automatic GPU detection (**Wgpu / Glow**). |
| **macOS (MacPorts)** | **In Testing** | **MacBook Pro A1278 (Mid 2012)** — macOS Ventura (OCLP) | Cross-compiled with Zig (`x86_64` & `arm64`), GPG-signed `PortIndex`, and **Glow** support. |
| **Linux (DNF / `.rpm`)** | **Published (untested)** | Pending validation on Fedora / RHEL / openSUSE | GPG-signed `repomd.xml.asc` metadata. |

---

## Included Applications & Roadmap

* **Available now:**
  * **NoteCraft**: Open-source, offline-first OneNote alternative built around local folders and plain files (HTML and CommonMark).
* **Planned additions:**
  * **MailCraft** (email client)
  * **WordCraft** (word processor)
  * **GridCraft** (spreadsheets)
  * **DeckCraft** (presentations)
  * **PdfCraft** (PDF viewer and editor)
  * **FigCraft** (vector design and prototyping)

---

## Installation Instructions

### 1. Android (F-Droid) — *Fully Tested*

1. Open the official **F-Droid** client on your Android device.
2. Go to **Settings** -> **Repositories** -> **`+`**.
3. Scan the QR code available at `https://github.io` or manually add the repository URL:
   ```text
   https://github.io
   ```
4. Refresh the catalog, search for **NoteCraft**, and tap **Install**.

### 2. Debian / Ubuntu / Linux Mint (APT) — *In Testing*

Import the repository GPG public key, add the APT source, and install NoteCraft:

```bash
curl -fsSL https://github.io | sudo gpg --dearmor -o /usr/share/keyrings/craft-repo.gpg
echo "deb [arch=amd64,arm64 signed-by=/usr/share/keyrings/craft-repo.gpg] https://github.io ./" | sudo tee /etc/apt/sources.list.d/craft-repo.list
sudo apt update
sudo apt install notecraft
```

### 3. Fedora / RHEL / openSUSE (DNF / YUM) — *In Testing*

```bash
sudo tee /etc/yum.repos.d/craft-repo.repo << 'EOF'
[craft-repo]
name=CraftRepo
baseurl=https://github.io
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://github.io
EOF
sudo dnf install notecraft
```

### 4. macOS (MacPorts) — *In Testing*

1. Add the repository to `/opt/local/etc/macports/sources.conf` (above the default `rsync://...` entry):
   ```text
   https://github.io
   ```
2. Sync the index and install NoteCraft:
   ```bash
   sudo port sync
   sudo port install notecraft
   ```
   *(Note: On legacy Macs running OpenCore Legacy Patcher or GPUs without full Metal support, you can force OpenGL by running `NOTECRAFT_RENDERER=glow notecraft`).*

---

## Repository Architecture

* **GitHub Pages (`gh-pages`)**: Hosts signed metadata (`InRelease`, `repomd.xml.asc`, `PortIndex.asc`, `index-v1.jar`, `index-v2.json`) and a browsable Debian-FTP-style index.
* **GitHub Releases**: Hosts desktop binary packages (`.deb`, `.rpm`, `.tar.gz`).
* **GitLab Package Registry**: Serves `.apk` packages via direct `HTTP/2 200 OK` downloads without `302` redirects for full F-Droid client compatibility.

---

## License

This project (packaging scripts, CI/CD automation, and repository configuration) is licensed under the **GNU General Public License v3.0 (GPL-3.0)**. Packaged applications remain under their respective upstream licenses (`MIT` / `Apache-2.0`).
