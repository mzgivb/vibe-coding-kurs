# Modul 2 – Werkzeug einrichten

🏠 [Kursübersicht](../README.md) · Modul 2 von 8

---

## 🎯 Lernziele

Nach diesem Modul kannst du …

- entscheiden, **welcher Weg** (Browser, online oder offline) zu dir passt,
- dein KI-Werkzeug **installieren und starten**,
- prüfen, ob alles funktioniert.

⏱️ **Zeit:** ca. 30 Minuten · **Voraussetzungen:** [Modul 1](01-was-ist-vibe-coding.md), ein
Laptop/PC mit Internet

---

## Drei Wege – du brauchst nur einen

Es gibt nicht *das eine* Vibe-Coding-Werkzeug. Wähle den Weg, der zu dir passt:

| Weg | Was? | Installation? | Internet? | Gut für |
|---|---|---|---|---|
| **Weg 0** | AIS.chat (oder eine andere Chat-KI) im Browser | keine | ja | sofort starten, jüngere Lernende |
| **Weg A** | opencode + DeepSeek V4.1 Flash Free (Cloud) | etwas | ja | der empfohlene Hauptweg |
| **Weg B** | opencode + Ollama (lokal) | mehr | **nein** | Offline, Datenschutz |

> 💡 **Tipp:** Wenn du unsicher bist, starte mit **Weg 0**. Du kannst jederzeit später auf
> Weg A umsteigen, wenn du „richtige" Projektdateien bearbeiten willst.

---

## Weg 0 – Ohne Installation (Chat-KI im Browser)

Der niedrigschwelligste Einstieg. Du brauchst nur einen Browser und einen Zugang zu einer Chat-KI.

**In der Schule: AIS.chat** – der KI-Chat für Schulen (früher *telli*):

- **Für Lehrkräfte kostenlos**, finanziert aus dem DigitalPakt Schule; das Land legt ein
  monatliches Nutzungsbudget fest.
- **Anmeldung mit dem Schulzugang** über VIDIS – du arbeitest pseudonymisiert.
- In den meisten Bundesländern verfügbar; freigeschaltet wird über die Schulleitung. In einigen
  Ländern (z. B. NRW) auch für Schülerinnen und Schüler, in Hessen ist vorher ein
  Kompetenznachweis nötig. Was bei dir gilt, steht im Schulportal deines Landes.
- Adresse: <https://ais-chat.schule>

**Privat oder außerhalb der Schule** gehen auch andere Chat-KIs:

- **ChatGPT** – <https://chatgpt.com> (ab 13 Jahren, mit Elternzustimmung)
- **Claude** – <https://claude.ai> (ab 18 Jahren)
- **Gemini** – <https://gemini.google.com>

> 💡 **Tipp:** Code-Aufträge verbrauchen mehr vom Nutzungsbudget als kurze Fragen. Lieber einen
> klaren, vollständigen Auftrag stellen (siehe [Prompt-Vorlage](../material/prompt-vorlage.md))
> als viele kleine.

**So gehst du vor:**

1. Im Chat beschreibst du dein Projekt (siehe die [Prompt-Vorlage](../material/prompt-vorlage.md)).
2. Die KI gibt dir den Code – meist eine oder mehrere Dateien.
3. Du **kopierst** den Code in eine Datei auf deinem Rechner (z. B. `index.html`) und öffnest
   sie. Für Webseiten kannst du den Code auch direkt in <https://codepen.io> oder
   <https://playcode.io> einfügen und sofort sehen.
4. Klappt etwas nicht? Beschreibe das Problem im Chat – die KI schickt dir eine neue Version.

> 🎓 **Für Lehrkräfte:** Weg 0 ist ideal für jüngere Klassen und für eine Frontal-Demo. Im
> Unterricht ist **AIS.chat** die erste Wahl. Bei anderen Anbietern beachtet die **Altersgrenzen** und gebt **keine personenbezogenen Daten** ein. Details in
> [Modul 6](06-sicherheit-datenschutz.md).

Der Rest dieses Moduls richtet **opencode** ein – ein KI-Werkzeug direkt im Terminal, das deine
Dateien selbst anlegt und ändert. Das ist mächtiger, aber optional. **Weg 0 reicht für die
Module 3 und 4 vollkommen aus.**

---

## Was ist „opencode"?

**opencode** ist ein kostenloser KI-Coding-Agent, der im **Terminal** läuft. Du tippst, was
entstehen soll – opencode legt die Dateien an und ändert sie selbstständig. Du wählst, welches
**KI-Modell** dahinter rechnet: in der Cloud (Weg A) oder lokal auf deinem Gerät (Weg B).

> **Was ist ein Terminal?** Ein Fenster, in das man Befehle tippt.
> - **macOS:** Programme → Dienstprogramme → *Terminal*
> - **Windows:** *Terminal* bzw. *PowerShell* (auf eigenen Geräten **als Administrator**, siehe unten)
> - **Linux:** `Strg + Alt + T`

### opencode installieren

> ℹ️ Dieser Kurs nutzt **opencode 2** (Stand November 2026). Ältere Anleitungen mit
> `opencode.ai/install` oder `npm install -g opencode-ai` installieren noch die Version 1.

**macOS / Linux** – ein Befehl, kopieren und ins Terminal einfügen:

```bash
curl -fsSL https://opencode.ai/v2/install | bash
```

Alternative am Mac mit Homebrew: `brew install anomalyco/tap/opencode-v2`. Wer gar kein Terminal
mag, findet auf [opencode.ai](https://opencode.ai) auch eine **Desktop-App** für macOS, Windows
und Linux.

Danach das **Terminal neu starten** (schließen und neu öffnen).

> ⚠️ **Wichtig (macOS): Falls danach `opencode` nicht gefunden wird** („command not found:
> opencode"), kennt das Terminal den Installationsort noch nicht. Dann diese zwei Zeilen ins
> Terminal kopieren und mit Enter bestätigen:
>
> ```bash
> echo 'export PATH="$HOME/.opencode/bin:$PATH"' >> ~/.zshrc
> source ~/.zshrc
> ```
>
> Hintergrund: opencode wird in den Ordner `~/.opencode/bin` installiert. Damit das Terminal
> den Befehl findet, muss dieser Ordner im sogenannten PATH stehen. Das Installationsskript
> trägt ihn normalerweise selbst in die Datei `~/.zshrc` ein (unter Linux meist `~/.bashrc`).
> Klappt das nicht, tragen die zwei Zeilen den Pfad dauerhaft nach.

**Windows – Variante 1 (empfohlen für eigene Geräte mit Admin-Rechten)**

Auf **Windows 11** ist das der einfachste Weg. Du brauchst **Administrator-Rechte** auf deinem
Gerät (auf einem eigenen Laptop hast du die in der Regel).

1. **Terminal als Administrator öffnen:** Start-Menü → „Terminal" eintippen → **Rechtsklick** →
   **„Als Administrator ausführen"**.
   > ⚠️ **Wichtigster Schritt!** Ohne Administrator-Rechte bricht die Installation mit der
   > Fehlermeldung `EPERM` ab. Das ist der mit Abstand häufigste Stolperstein.
2. **Node.js installieren:**
   ```powershell
   winget install OpenJS.NodeJS.LTS
   ```
3. **Terminal schließen und wieder als Administrator öffnen** (damit Node erkannt wird).
4. **opencode installieren:**
   ```powershell
   npm install -g @opencode/cli
   ```

> 🪄 **Noch einfacher – das Helfer-Skript:** Statt der Schritte 2–4 kannst du das fertige Skript
> [material/install-opencode-windows.ps1](../material/install-opencode-windows.ps1) ausführen. Es
> prüft die Admin-Rechte, installiert Node.js und opencode und meldet jeden Schritt. Im
> **als Administrator** geöffneten Terminal, aus dem Kurs-Ordner heraus:
>
> ```powershell
> powershell -ExecutionPolicy Bypass -File .\material\install-opencode-windows.ps1
> ```

**Windows – Variante 2 (Alternative): WSL**

Nur nötig, wenn du lieber in einer Linux-Umgebung arbeitest. Aufwändiger (Neustart, Ubuntu-Setup).

1. PowerShell **als Administrator** öffnen (Rechtsklick → „Als Administrator ausführen").
2. `wsl --install` ausführen, PC neu starten (Ubuntu wird automatisch eingerichtet).
3. Im WSL-Terminal dann den macOS/Linux-Befehl von oben ausführen.

> 💡 **PowerShell-Version?** Wichtig ist vor allem, das Terminal **als Administrator** zu starten.
> Bricht `npm install -g` trotzdem mit `EPERM` ab, liegt es oft an der alten vorinstallierten
> Windows PowerShell 5.1. Dann **PowerShell 7** installieren (`winget install Microsoft.PowerShell`)
> und den Befehl dort wiederholen – das Helfer-Skript erledigt das automatisch.

### Installation prüfen

```bash
opencode --version
```

Erscheint eine Versionsnummer, hat es geklappt. ✅

---

## Weg A – opencode + DeepSeek V4.1 Flash Free (empfohlen)

DeepSeek V4.1 Flash Free ist aktuell **kostenlos** über opencode nutzbar. In der Modell-Liste sind
alle kostenlosen Modelle mit **„Free"** markiert.

> ⚠️ **Datenschutz bei DeepSeek:** DeepSeek ist das Modell eines **chinesischen Anbieters** –
> deine Eingaben werden auf dessen Servern außerhalb der EU verarbeitet. Gib daher **keine
> personenbezogenen Daten** ein (keine echten Namen, Noten, Adressen – Details in
> [Modul 6](06-sicherheit-datenschutz.md)). Für die Übungen dieses Kurses ist das unkritisch,
> weil nur Übungsprojekte und erfundene Daten verwendet werden. Sobald du mit **sensiblen
> Daten** arbeiten willst, führt der Weg zwingend über die **lokale KI (Weg B, Ollama)** –
> dort verlassen die Daten deinen Rechner nicht.

1. opencode starten:
   ```bash
   opencode
   ```
2. Im Browser bei der [OpenCode-Konsole](https://opencode.ai/console) ein **Konto erstellen**
   oder anmelden und einen **API-Key kopieren**.
3. In opencode `/connect` eingeben, Enter drücken, den Anbieter **OpenCode** auswählen.
4. Den API-Key einfügen (`Strg+V` / `Cmd+V`).
5. `/models` eingeben, Enter → **DeepSeek V4.1 Flash Free** auswählen.

**Fertig!** Wechsle in einen Projektordner und leg los:

```bash
mkdir ~/vibe-coding && cd ~/vibe-coding
opencode
```

> ⚠️ **Hinweis:** Welche Modelle kostenlos sind, ändert sich immer wieder. Falls DeepSeek einmal
> nicht verfügbar ist, wähle unter `/models` ein anderes „Free"-Modell, nutze Weg B (Ollama) oder
> Weg 0 (Browser).

---

## Weg B – opencode + Ollama (offline)

Nur nötig, wenn du **ohne Internet** arbeiten willst oder Daten lokal halten musst.

**Ollama installieren:**

```bash
# macOS
brew install ollama
# Linux
curl -fsSL https://ollama.com/install.sh | sh
# Windows → in WSL den Linux-Befehl ausführen
```

**Modell herunterladen** (kompaktes Modell, ca. 2 GB Download – läuft auch auf Laptops ohne
Spezial-Hardware, ab etwa 4 GB freiem Arbeitsspeicher):

```bash
ollama pull qwen2.5-coder:3b
```

**Wichtig – 16k-Variante anlegen** (sonst bearbeitet opencode keine Dateien). Dafür legst du eine
Modell-Kopie mit größerem Kontextfenster an:

```bash
printf 'FROM qwen2.5-coder:3b\nPARAMETER num_ctx 16384\n' > Modelfile
ollama create qwen2.5-coder:3b-16k -f Modelfile
```

Unter **Windows (PowerShell)** lauten die beiden Zeilen:

```powershell
Set-Content Modelfile "FROM qwen2.5-coder:3b`nPARAMETER num_ctx 16384"
ollama create qwen2.5-coder:3b-16k -f Modelfile
```

**opencode mit Ollama verbinden** – in opencode 2 passiert das **automatisch**: Läuft Ollama auf
deinem Rechner, findet opencode die lokalen Modelle von selbst. Eine Konfigurationsdatei ist nicht
mehr nötig. Starte `opencode`, tippe `/models` und wähle **qwen2.5-coder:3b-16k**.

> Läuft Ollama nicht? Starte es mit `ollama serve` (bzw. die Ollama-App öffnen) und versuch es
> erneut.

> Wer einen Laptop mit **≥ 8 GB RAM** hat, kann das stärkere `qwen2.5-coder:7b` (bzw.
> `...:7b-16k`) verwenden – bessere Ergebnisse, höherer Speicherbedarf.

---

## Mini-Befehlsreferenz für opencode

```text
opencode        # Programm im Terminal starten
/connect        # Modell-Anbieter verbinden (z. B. OpenCode → DeepSeek V4.1 Flash Free)
/models         # Modell auswählen
Strg+C          # opencode beenden
```

Danach einfach lostippen, was entstehen soll. Für die Praxis-Module brauchst du außerdem oft
**Node.js** und **Python** – prüfe mit `node --version` und `python3 --version`, ob sie da sind
(beide gibt es kostenlos auf [nodejs.org](https://nodejs.org/) bzw. [python.org](https://www.python.org/)).

---

## 🛠️ Praxis: Erster Kontakt

Egal welcher Weg – stelle deinem Werkzeug **eine erste Aufgabe**, um zu sehen, dass es reagiert:

> Schreibe eine einzelne HTML-Datei `hallo.html`, die in großer Schrift „Hallo Vibe Coding!"
> anzeigt und den Hintergrund in einem sanften Blauton einfärbt.

- **Weg 0:** Code aus dem Chat in eine Datei `hallo.html` kopieren und im Browser öffnen.
- **Weg A/B:** In opencode den Prompt eintippen; opencode legt `hallo.html` an. Datei im Browser
  öffnen.

Wenn du „Hallo Vibe Coding!" auf blauem Grund siehst: **Dein Werkzeug läuft.** 🎉

---

## ✅ Selbstcheck (Kurzcheck vor Modul 3)

- Ich habe einen Weg gewählt (0, A oder B).
- Mein Werkzeug reagiert auf einen Prompt.
- (Weg A/B) `opencode --version` zeigt eine Version.
- Ich konnte die Datei `hallo.html` im Browser öffnen.

**Frage: Warum braucht der Ollama-Weg die „16k"-Modellvariante?**

<details>
<summary>Lösung</summary>

Weil das Modell ein ausreichend großes **Kontextfenster** braucht, um ganze Dateien zu lesen und
zu bearbeiten. Mit zu kleinem Kontext „bearbeitet opencode keine Dateien". Die Zeile
`PARAMETER num_ctx 16384` im Modelfile stellt das Kontextfenster auf rund 16.000 Token.

</details>

> **Keine Panik bei Problemen.** Wenn etwas klemmt: Frag die KI selbst nach Hilfe, probiere
> Weg 0 als Ausweichlösung, oder schreib eine Mail an [jochen.leeder@mzgivb.de](mailto:jochen.leeder@mzgivb.de).
> Ausführliche Installationshilfen liegen bereit – für [Windows](../material/install-opencode-windows.ps1)
> und für [Linux Mint](../material/install-opencode-linux-mint.sh).

---

## 📋 Aufgaben

> Abhaken speichert direkt in dieser Datei. In **MindGraph Notes** erscheinen diese Aufgaben automatisch im **Tasks**-Widget und am Fälligkeitstag im **Focus**. Übersicht & Kursfahrplan: [Aufgaben.md](../Aufgaben.md).

- [ ] Wähle deinen Werkzeug-Weg (0, A oder B) und richte ihn ein #kurs/modul-2 (@[[2026-12-03]])
- [ ] Stelle die erste Aufgabe und erzeuge `hallo.html`, öffne sie im Browser #kurs/modul-2 (@[[2026-12-03]])

---

⬅️ [Modul 1](01-was-ist-vibe-coding.md) · 🏠 [Übersicht](../README.md) · ➡️ [Modul 3: Deine erste Webseite](03-erste-webseite.md)
