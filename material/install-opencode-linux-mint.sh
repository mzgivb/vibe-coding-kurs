#!/usr/bin/env bash
# ================================================================
# Installationsscript: opencode 2 + DeepSeek V4.1 / Ollama
# Für: Linux Mint (getestet ab 21.x)
# ================================================================
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_step()  { echo -e "\n${BLUE}==>${NC} ${GREEN}$1${NC}"; }
print_info()  { echo -e "    ${YELLOW}::${NC} $1"; }
print_ok()    { echo -e "    ${GREEN}✓${NC} $1"; }
print_fail()  { echo -e "    ${RED}✗${NC} $1"; }

# ----- Voraussetzungen -------------------------------------------------------
print_step "System-Pakete aktualisieren"
sudo apt update && sudo apt upgrade -y

print_step "Python3, Node.js & npm installieren (werden für die Demo-Projekte benötigt)"
if ! command -v node &>/dev/null; then
    sudo apt install -y python3 python3-pip nodejs npm curl
    print_ok "Python3, Node.js & npm installiert"
else
    print_ok "Bereits installiert: node $(node --version), npm $(npm --version)"
fi

# ----- opencode installieren ------------------------------------------------
print_step "opencode installieren"
if command -v opencode &>/dev/null; then
    print_ok "opencode bereits installiert ($(opencode --version))"
else
    curl -fsSL https://opencode.ai/v2/install | bash
    print_ok "opencode installiert"
fi

# opencode in PATH (für Linux Mint: ~/.bashrc)
if ! grep -q ".opencode/bin" "$HOME/.bashrc" 2>/dev/null; then
    echo '' >> "$HOME/.bashrc"
    echo '# opencode' >> "$HOME/.bashrc"
    echo 'export PATH="$HOME/.opencode/bin:$PATH"' >> "$HOME/.bashrc"
    print_ok "opencode zum PATH in ~/.bashrc hinzugefügt"
fi
# Damit es sofort in dieser Shell gilt
export PATH="$HOME/.opencode/bin:$PATH"

# ----- Ollama + lokales Modell (Offline-Fallback) ---------------------------
print_step "Ollama installieren (Offline-Fallback)"
if command -v ollama &>/dev/null; then
    print_ok "Ollama bereits installiert"
else
    curl -fsSL https://ollama.com/install.sh | sh
    print_ok "Ollama installiert"
fi

print_step "Lokales KI-Modell herunterladen (ca. 1,9 GB – bitte Geduld)"
ollama pull qwen2.5-coder:3b
print_ok "qwen2.5-coder:3b heruntergeladen"

MODELFILE="$(mktemp)"
printf 'FROM qwen2.5-coder:3b\nPARAMETER num_ctx 16384\n' > "$MODELFILE"
ollama create qwen2.5-coder:3b-16k -f "$MODELFILE"
rm -f "$MODELFILE"
print_ok "16k-Kontext-Variante angelegt (qwen2.5-coder:3b-16k)"
print_info "opencode 2 findet Ollama automatisch – eine Konfigurationsdatei ist nicht nötig"

# ----- MindGraph Notes installieren (Live-Demo-App) -------------------------
print_step "MindGraph Notes installieren (Demo-App für die Fortbildung)"
# Neueste Version von GitHub ermitteln; ohne Antwort die zuletzt geprüfte Version nehmen
MG_VERSION="$(curl -fsSL https://api.github.com/repos/bydb/mindgraph-notes/releases/latest 2>/dev/null \
    | grep -m1 '"tag_name"' | sed -E 's/.*"v?([^"]+)".*/\1/' || true)"
MG_VERSION="${MG_VERSION:-1.4.12}"
MG_ARCH="$(dpkg --print-architecture)"   # amd64 oder arm64
MG_DEB="/tmp/mindgraph-notes.deb"
print_info "Lade MindGraph Notes ${MG_VERSION} (${MG_ARCH})"
curl -fsSL -o "$MG_DEB" "https://github.com/bydb/mindgraph-notes/releases/download/v${MG_VERSION}/mindgraph-notes_${MG_VERSION}_${MG_ARCH}.deb"
sudo dpkg -i "$MG_DEB" 2>/dev/null || sudo apt install -y -f
rm -f "$MG_DEB"
print_ok "MindGraph Notes ${MG_VERSION} installiert"

# ----- Demo-Projekt-Verzeichnis anlegen -------------------------------------
DEMO_DIR="$HOME/vibe-coding-demo"
mkdir -p "$DEMO_DIR"
print_ok "Demo-Verzeichnis: $DEMO_DIR"

# ----- Fertig ---------------------------------------------------------------
echo ''
echo '============================================================'
echo -e "  ${GREEN}Installation abgeschlossen!${NC}"
echo '============================================================'
echo ''
echo -e "${YELLOW}So startest du opencode:${NC}"
echo ''
echo "  1. Terminal NEU öffnen (damit der PATH geladen wird)"
echo ''
echo "  2. Ins Demo-Verzeichnis wechseln:"
echo "     cd ~/vibe-coding-demo"
echo ''
echo "  3. opencode starten:"
echo "     opencode"
echo ''
echo -e "${YELLOW}DeepSeek V4.1 Flash Free (empfohlen – Cloud, kein lokales Modell nötig):${NC}"
echo ''
echo "  Im Browser: opencode.ai/console → Konto anlegen → API-Key kopieren"
echo "  In opencode nach dem Start:"
echo "    /connect → OpenCode auswählen → API-Key einfügen"
echo "    /models → DeepSeek V4.1 Flash Free auswählen"
echo "    Beenden mit Strg+C"
echo ''
echo -e "${YELLOW}Live-Demo-App MindGraph Notes:${NC}"
echo ''
echo "  Ist bereits installiert und startbereit."
echo "  Im Terminal mit folgendem Befehl starten:"
echo "    mindgraph-notes"
echo ''
echo -e "${YELLOW}Offline-Fallback (funktioniert ohne Internet – auch auf älteren Laptops):${NC}"
echo ''
echo "  opencode starten und Ollama-Modell auswählen:"
echo "    /models → qwen2.5-coder:3b-16k"
echo ''
echo '============================================================'
echo -e "  ${GREEN}Alles bereit für den Vibe-Coding-Kurs!${NC}"
echo '============================================================'
