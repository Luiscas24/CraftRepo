# CraftRepo (`craft-repo`)

[Español](README.md) | [English](README.en.md) | **Português**

Repositório multiplataforma automatizado e assinado criptograficamente para distribuir a suíte de aplicativos livres **Craft** (construída em Rust puro sobre `egui`/`eframe`) com suporte nativo para hardware moderno e legado através de autodeteção inteligente de renderização (**Wgpu** / **Glow**).

---

## Estado atual e matriz de testes

| Plataforma / Gerenciador | Estado | Hardware de referência testado | Notas técnicas |
| :--- | :--- | :--- | :--- |
| **Android (F-Droid)** | **Testado e operacional** | **Lenovo Tab M10 Plus** (MediaTek Helio P22 / PowerVR GE8320) | Índice assinado (`index-v1` + `index-v2`), download direto `HTTP 200` e alternância automática para **Glow (OpenGL ES)**. |
| **Linux (APT / `.deb`)** | **Em testes** | **MacBook Pro A1278 (Mid 2012)** — Linux Mint (Intel HD Graphics 4000) | Pacote `.deb` assinado com GPG e autodeteção de GPU (**Wgpu / Glow**). |
| **macOS (MacPorts)** | **Em testes** | **MacBook Pro A1278 (Mid 2012)** — macOS Ventura (OCLP) | Compilação cruzada com Zig (`x86_64` e `arm64`), `PortIndex` assinado com GPG e suporte **Glow**. |
| **Linux (DNF / `.rpm`)** | **Publicado (sem teste físico)** | Pendente de validação no Fedora / RHEL / openSUSE | Metadados `repomd.xml.asc` assinados com GPG. |

---

## Aplicativos incluídos e roteiro futuro

* **Disponível agora:**
  * **NoteCraft**: Alternativa livre e *offline-first* ao OneNote, baseada em pastas e arquivos locais (HTML e CommonMark).
* **Próximas adições planejadas:**
  * **MailCraft** (cliente de e-mail)
  * **WordCraft** (processador de texto)
  * **GridCraft** (planilhas)
  * **DeckCraft** (apresentações)
  * **PdfCraft** (visualizador e editor de PDF)
  * **FigCraft** (design vetorial e prototipagem)

---

## Instruções de instalação

### 1. Android (F-Droid) — *Totalmente testado*

1. Abra o cliente oficial **F-Droid** no seu dispositivo Android.
2. Vá em **Configurações** -> **Repositórios** -> **`+`**.
3. Escaneie o código QR disponível em `https://github.io` ou adicione manualmente o endereço do repositório:
   ```text
   https://github.io
   ```
4. Atualize o catálogo, procure por **NoteCraft** e toque em **Instalar**.

### 2. Debian / Ubuntu / Linux Mint (APT) — *Em testes*

Importe a chave pública GPG do repositório, adicione a fonte APT e instale o NoteCraft:

```bash
curl -fsSL https://github.io | sudo gpg --dearmor -o /usr/share/keyrings/craft-repo.gpg
echo "deb [arch=amd64,arm64 signed-by=/usr/share/keyrings/craft-repo.gpg] https://github.io ./" | sudo tee /etc/apt/sources.list.d/craft-repo.list
sudo apt update
sudo apt install notecraft
```

### 3. Fedora / RHEL / openSUSE (DNF / YUM) — *Em testes*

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

### 4. macOS (MacPorts) — *Em testes*

1. Adicione o repositório em `/opt/local/etc/macports/sources.conf` (antes da linha padrão `rsync://...`):
   ```text
   https://github.io
   ```
2. Sincronize o índice e instale o NoteCraft:
   ```bash
   sudo port sync
   sudo port install notecraft
   ```
   *(Nota: Em Macs antigos com OpenCore Legacy Patcher ou GPUs sem suporte completo ao Metal, você pode forçar OpenGL executando `NOTECRAFT_RENDERER=glow notecraft`).*

---

## Arquitetura do repositório

* **GitHub Pages (`gh-pages`)**: Hospeda os metadados assinados (`InRelease`, `repomd.xml.asc`, `PortIndex.asc`, `index-v1.jar`, `index-v2.json`) e o índice navegável estilo Debian FTP.
* **GitHub Releases**: Hospeda os pacotes binários para desktop (`.deb`, `.rpm`, `.tar.gz`).
* **GitLab Package Registry**: Serve os pacotes `.apk` via download direto `HTTP/2 200 OK` sem redirecionamentos `302` para total compatibilidade com o cliente F-Droid.

---

## Licença

Este projeto (scripts de empacotamento, automação CI/CD e configuração de repositórios) é distribuído sob a licença **GNU General Public License v3.0 (GPL-3.0)**. Os aplicativos empacotados mantêm suas respectivas licencias originais (`MIT` / `Apache-2.0`).
