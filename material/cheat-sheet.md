# Cheat-Sheet – Vibe Coding

Die wichtigsten Punkte des Kurses auf einen Blick. 🏠 [Zurück zur Übersicht](../README.md)

---

## Was ist Vibe Coding?

Du beschreibst in Alltagssprache, was eine Anwendung tun soll. Die KI schreibt den Code.
Du testest das Ergebnis und beschreibst, was geändert werden soll.

> *„I just vibe. I'm not really writing code."* — Andrej Karpathy (2025)

---

## Der 4-Schritte-Zyklus

| Schritt | Was du tust |
|---|---|
| 1. **Beschreiben** | In natürlicher Sprache sagen, was die Anwendung können soll. |
| 2. **Generieren lassen** | Die KI erzeugt eine erste Version. |
| 3. **Testen** | Ausführen/öffnen und prüfen: Tut es, was es soll? |
| 4. **Nachsteuern** | Fehler/Wünsche beschreiben – Verhalten korrigieren, nicht Code debuggen. Zurück zu 2. |

> 🧠 **Verstehens-Check (gehört in jeden Durchlauf):** Lass dir erklären, was die KI gebaut
> hat – und formuliere **vorher** deine Erwartung. Bei Skripten, die Dateien verändern,
> ist das Pflicht **vor** dem Ausführen. Das Lernen geschieht nicht nebenbei – es steckt in
> Beschreiben, Testen, Beurteilen.

---

## Guter Prompt – das Rezept

```text
Ich möchte per Vibe Coding ein kleines Projekt erstellen.

Ziel:        [Was soll am Ende funktionieren?]
Zielgruppe:  [Wer nutzt es?]
Wichtige Funktionen:
  1. [...]
  2. [...]
Technischer Rahmen: [Webseite / Python-Datei / Electron-App]

Bitte erstelle eine einfache erste Version.
Erkläre kurz, wie ich sie starte.
Halte die Struktur übersichtlich. Baue keine unnötige Komplexität ein.
```

---

## Drei Zieltypen

| Typ | Gut für | Starten mit |
|---|---|---|
| **Webseite (HTML/JS)** | interaktive Inhalte, Prototypen | Datei im Browser öffnen |
| **Python-Skript** | Automatisierung, Datenverarbeitung | `python3 datei.py` |
| **Electron-App** | Desktop-Anwendungen | `npm install && npm start` |

---

## Werkzeug-Wege

| Weg | Was | Internet | Kosten |
|---|---|---|---|
| **0** | AIS.chat im Browser (privat auch ChatGPT, Claude, Gemini) | ja | für Lehrkräfte kostenlos |
| **A** | opencode + DeepSeek V4.1 Flash Free (Cloud) | ja | kostenlos* |
| **B** | opencode + Ollama (lokal) | nein | kostenlos |

\* Welche Modelle kostenlos sind, ändert sich – in `/models` mit „Free" markiert.

> ⚠️ **Datenschutz:** In der Schule **AIS.chat** nutzen (pseudonymisierte Anmeldung über den
> Schulzugang). DeepSeek (Weg A) = **chinesischer Anbieter**, ChatGPT/Claude/Gemini =
> US-Anbieter – nirgendwo personenbezogene Daten eingeben. **Sensible Daten → nur Weg B**
> (Ollama, lokal).

**opencode-Befehle:** `opencode` (starten) · `/connect` (Anbieter) · `/models` (Modell) · `Strg+C` (beenden)

---

## opencode 2 installieren (Kurzfassung)

| System | Befehl(e) |
|---|---|
| **macOS / Linux** | `curl -fsSL https://opencode.ai/v2/install \| bash` |
| **Windows 11** | Terminal **als Administrator**, dann: `winget install OpenJS.NodeJS.LTS` → Terminal neu öffnen → `npm install -g @opencode/cli` |

Danach **Terminal neu öffnen** und prüfen: `opencode --version` (Versionsnummer = ✅).

> ⚠️ **Windows-Stolperstein:** Das Terminal **muss als Administrator** laufen
> (Start → „Terminal" → Rechtsklick → „Als Administrator ausführen"), sonst bricht die
> Installation mit `EPERM` ab. Hilft das nicht, PowerShell 7 verwenden
> (`winget install Microsoft.PowerShell`).
> Fertiges Helfer-Skript: [material/install-opencode-windows.ps1](install-opencode-windows.ps1).

---

## Abläufe automatisieren: Skill vs. Befehl

| | **Befehl** | **Skill** |
|---|---|---|
| Aufruf | du tippst `/name` | die KI lädt ihn selbst, wenn die Aufgabe passt |
| Datei | `commands/name.md` | `skills/name/SKILL.md` |
| Gut für | bewusst gestartete Schritte | dauerhafte Fähigkeit der KI |

**Skill anlegen (global, für alle Projekte):** Ordner + Datei
`~/.config/opencode/skills/<name>/SKILL.md`, oben ein Frontmatter mit `name:` und `description:`,
darunter die Anleitung. **opencode danach neu starten.** Details: [Modul 8](../module/08-skills-ablaeufe-automatisieren.md).

> 🎓 Skills machen Korrektur & Vorbereitung **gleichmäßiger und schneller** – aber: **keine echten
> Schülerdaten** in die Cloud, **keine automatische Note**, fachliche Letztverantwortung bleibt bei dir.

---

## Die 5 Reflexionsfragen

1. Was konnte ich beschreiben, ohne Code zu schreiben?
2. Wo musste ich trotzdem testen und beurteilen?
3. Welche Fehler konnte ich durch genauere Sprache beheben?
4. Wo wurde es riskant, weil ich den Code nicht vollständig verstanden habe?
5. Welche Kompetenzen brauchen Lernende, wenn KI Code erzeugen kann?

---

## Sicherheits-Checkliste

- Keine echten (Schüler-)Daten in KI-Chats.
- Bei Datei-Operationen (Python) erst mit Kopien testen.
- Generierten Code kurz überfliegen – tut er, was er soll?
- Keine Zugangsdaten / API-Keys in Prompts.
- Bei Unsicherheit: von einer Person mit Programmiererfahrung prüfen lassen.

---

## Vibe Coding vs. AI-Assisted Engineering

| | Vibe Coding | AI-Assisted Engineering |
|---|---|---|
| Wofür? | Prototypen, Experimente, persönliche Tools | Produktive Software, Teamprojekte |
| Verantwortung? | Die KI macht den Code | Mensch behält Kontrolle und Review |
| Risiko? | Versteckte Fehler, Sicherheitslücken | Aufwändiger, braucht mehr Fachwissen |

---

> *Vibe Coding senkt die Einstiegshürde – Testen, Beurteilen und kritisches Denken bleiben
> menschliche Kernkompetenzen.*
