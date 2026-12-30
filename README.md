<div align="center">
  <img src="./assets/menos-eugene-logo.png" alt="Logo officiel Menos-Eugène" width="128" height="128" />
  <h1>Menos-Eugène</h1>
  <p><strong>Le navigateur web desktop nouvelle génération : ultra-léger, propulsé par Rust &amp; Tauri v2, équipé d'un Notebook Data Science (.ipynb), d'un éditeur de Notes WYSIWYG et d'un Trousseau chiffré AES-256-GCM.</strong></p>

  <p>
    <img src="https://img.shields.io/badge/Version-1.2.4-10b981?style=for-the-badge" alt="Version 1.2.4" />
    <img src="https://img.shields.io/badge/Moteur-Rust%20%2B%20Tauri%20v2-0f172a?style=for-the-badge&logo=rust" alt="Rust Tauri v2" />
    <img src="https://img.shields.io/badge/macOS-Intel%20%26%20Apple%20Silicon-334155?style=for-the-badge&logo=apple" alt="macOS" />
    <img src="https://img.shields.io/badge/Windows-x64-0284c7?style=for-the-badge&logo=windows" alt="Windows x64" />
    <img src="https://img.shields.io/badge/Linux-x64%20(.deb%20%2F%20.AppImage)-f59e0b?style=for-the-badge&logo=linux" alt="Linux x64" />
  </p>
</div>

---

## À propos de Menos-Eugène

**Menos-Eugène** est un navigateur web desktop moderne conçu pour allier **vitesse d'exécution native**, **faible consommation mémoire** et **productivité intégrée** sans dépendre d'un moteur Chromium lourd.

Construit sur une architecture hybride **Rust + Tauri v2 + React**, Menos-Eugène utilise les moteurs WebView natifs du système d'exploitation (avec moteur Safari moderne WebKit/Metal sur macOS, WebView2 sur Windows et WebKitGTK sur Linux), offrant une empreinte disque et RAM nettement inférieure aux navigateurs traditionnels tout en restant compatible avec les applications web exigeantes (**Google Workspace — Docs, Sheets, Gmail, Gemini — Facebook, WhatsApp Web, GitHub, Vercel, YouTube**).

---

## Installation rapide en 1 commande (recommandée — sans alerte navigateur)

Télécharge automatiquement la dernière **Release GitHub officielle**, vérifie l'empreinte **SHA-256**, supprime l'attribut de quarantaine macOS / `Zone.Identifier` Windows et installe **Menos-Eugène** :

- **macOS (Intel & Apple Silicon) / Linux :**
  ```bash
  curl -fsSL https://raw.githubusercontent.com/FAAB-EXPERT/menos-eugene-app/main/install.sh | bash
  ```
- **Windows 10 / 11 (PowerShell) :**
  ```powershell
  irm https://raw.githubusercontent.com/FAAB-EXPERT/menos-eugene-app/main/install.ps1 | iex
  ```

---

## Téléchargements directs (GitHub Releases)

Vous pouvez également récupérer directement les installateurs depuis la page [**Dernière Release GitHub**](https://github.com/FAAB-EXPERT/menos-eugene-app/releases/latest) ou les liens ci-dessous :

| Système d'exploitation | Architecture | Format & Fichier | Taille | Téléchargement direct |
| :--- | :--- | :--- | :--- | :--- |
| **macOS Intel** *(Monterey 12+ → Sequoia)* | `x86_64` | `.dmg` (`menos-eugene_1.2.4_x64.dmg`) | `6.8 Mo` | [Télécharger `.dmg` (Intel)](./macos-intel/menos-eugene_1.2.4_x64.dmg) · [Release v1.2.4](https://github.com/FAAB-EXPERT/menos-eugene-app/releases/download/v1.2.4/menos-eugene_1.2.4_x64.dmg) |
| **macOS Intel** *(Archive `.app.zip`)* | `x86_64` | `.zip` (`menos-eugene_macos-intel.app.zip`) | `7.0 Mo` | [Télécharger `.app.zip` (Intel)](./macos-intel/menos-eugene_macos-intel.app.zip) · [Release v1.2.4](https://github.com/FAAB-EXPERT/menos-eugene-app/releases/download/v1.2.4/menos-eugene_macos-intel.app.zip) |
| **macOS Apple Silicon** *(M1 / M2 / M3 / M4)* | `aarch64 (ARM64)` | `.dmg` (`menos-eugene_1.2.4_aarch64.dmg`) | `6.7 Mo` | [Télécharger `.dmg` (Silicon)](./macos-silicon/menos-eugene_1.2.4_aarch64.dmg) · [Release v1.2.4](https://github.com/FAAB-EXPERT/menos-eugene-app/releases/download/v1.2.4/menos-eugene_1.2.4_aarch64.dmg) |
| **macOS Apple Silicon** *(Archive `.app.zip`)* | `aarch64 (ARM64)` | `.zip` (`menos-eugene_macos-silicon.app.zip`) | `6.9 Mo` | [Télécharger `.app.zip` (Silicon)](./macos-silicon/menos-eugene_macos-silicon.app.zip) · [Release v1.2.4](https://github.com/FAAB-EXPERT/menos-eugene-app/releases/download/v1.2.4/menos-eugene_macos-silicon.app.zip) |
| **Windows 10 / 11** *(v1.2.3 — v1.2.4 en attente CI)* | `x86_64 (64-bit)` | `.exe` (`menos-eugene_1.2.3_x64-setup.exe`) | `4.7 Mo` | [Télécharger `.exe`](./windows-x64/menos-eugene_1.2.3_x64-setup.exe) · [Release v1.2.4](https://github.com/FAAB-EXPERT/menos-eugene-app/releases/download/v1.2.4/menos-eugene_1.2.3_x64-setup.exe) |
| **Windows 10 / 11** *(Package MSI — v1.2.3)* | `x86_64 (64-bit)` | `.msi` (`menos-eugene_1.2.3_x64_en-US.msi`) | `5.8 Mo` | [Télécharger `.msi`](./windows-x64/menos-eugene_1.2.3_x64_en-US.msi) · [Release v1.2.4](https://github.com/FAAB-EXPERT/menos-eugene-app/releases/download/v1.2.4/menos-eugene_1.2.3_x64_en-US.msi) |
| **Linux** *(Debian / Ubuntu / Mint — v1.2.3)* | `x86_64 (amd64)` | `.deb` (`menos-eugene_1.2.3_amd64.deb`) | `6.7 Mo` | [Télécharger `.deb`](./linux-x64/menos-eugene_1.2.3_amd64.deb) · [Release v1.2.4](https://github.com/FAAB-EXPERT/menos-eugene-app/releases/download/v1.2.4/menos-eugene_1.2.3_amd64.deb) |
| **Linux** *(AppImage universel — v1.2.3)* | `x86_64 (amd64)` | `.AppImage` (`menos-eugene_1.2.3_amd64.AppImage`) | `81.3 Mo` | [Télécharger `.AppImage`](./linux-x64/menos-eugene_1.2.3_amd64.AppImage) · [Release v1.2.4](https://github.com/FAAB-EXPERT/menos-eugene-app/releases/download/v1.2.4/menos-eugene_1.2.3_amd64.AppImage) |

> **Statut Windows & Linux :** les builds natifs `v1.2.4` Windows et Linux seront ajoutés dès la réinitialisation du quota GitHub Actions. En attendant, les vrais installateurs `v1.2.3` restent proposés ci-dessus (sans boucle de mise à jour).

> **Intégrité :** Empreintes SHA-256 disponibles dans [`SHA256SUMS.txt`](./SHA256SUMS.txt) ([Release v1.2.4](https://github.com/FAAB-EXPERT/menos-eugene-app/releases/download/v1.2.4/SHA256SUMS.txt)) · Manifeste de mise à jour : [`latest.json`](./latest.json).

> **Important :** Ce dépôt public héberge uniquement les **binaires et installateurs officiels prêts à l'emploi** pour les utilisateurs finaux.

---

## Nouveautés de la version `v1.2.4`

- **Catalogue étendu à 229 extensions (+64 nouvelles) :** IA Codage & Gemini (`ChatGPT`, `Claude AI`, `DeepSeek`, `Gemini Web`, `Google AI Studio`, `Google Colab`, `Google Flow`, `Google Stitch`, `NotebookLM`, `Perplexity`, `Bolt.new`, `Lovable`, `Replit`, `v0`), IA Photo/Vidéo/3D/AEC/LaTeX (`Midjourney`, `Firefly`, `Runway`, `Kling`, `Meshy`, `Spline 3D`, `Gamma`, `Overleaf`, etc.), Cloud/PaaS & Bases Serverless (`AWS`, `Azure`, `GCP`, `Cloudflare`, `Supabase`, `Firebase`, `Vercel`, `Netlify`, `Railway`, `Neon`, `Turso`, `MongoDB Atlas`).
- **Calendrier & Pilotage Pro (`agenda-calendrier` v2.0) :** 4 vues calendrier, Macro-Planning FCFA, suivi & écarts, diagramme de Gantt, matrice RACI, Kanban et export CSV / `.ics`.
- **SQL Studio & Dev Runner multi-stacks :** requêtage multi-moteurs (`DuckDB` externe, `SQLite`, `PostgreSQL`, `MySQL`), exécution directe des projets Web/Node/Bun/Python/Rust/Go/PHP/Tauri/Electron depuis Code Studio avec terminal intégré (`/api/v1/dev/*`), exécution silencieuse cross-OS et assistant clavier `smartCodeAssist`.
- **Navigation multi-vues, thèmes universels & explorateur enrichi :** mode côte à côte persistant, propagation instantanée du thème Clair/Sombre dans toutes les extensions iframe (`MenosEugeneSDK`), déplacement/export Bureau/import de dossier filtré et guide multi-OS des moteurs (`/api/v1/toolchains/guide`).
- **Détection PWA renforcée :** sondage automatique des manifestes standards même derrière un login et nouveau bouton pilule **« Installer »** dans la barre d'adresse.

<details>
<summary>Voir les nouveautés de la version <code>v1.2.3</code></summary>

- **Édition complète des Profils isolés :** champ **e-mail** (`email?: string`) sur chaque profil, bouton **Modifier (`✎`)** sur tous les profils (y compris `Profil 1` et le profil actif) pour changer nom, e-mail et couleur **sans perdre les cookies/sessions**, plus raccourci **« Compte Google »**.
- **Curseur fluide dans Google Mode IA (macOS Intel) :** routage natif optimisé, déplacement synchrone 0 ms avec repaint silencieux du curseur (`forceCaretRepaint`), pause automatique du traducteur pendant la frappe et exemption de tous les domaines `google.*`.
- **Catalogue massif de 165 extensions :** `Horloge & Fuseaux`, `Agenda`, `Météo`, `LaTeX Studio`, séparation de `Data Engineering`, `Code Studio`, `App Builder`, `App Migrator`, **7 moteurs externes** (`Python`, `Node.js`, `Rust`, `Go`, `PHP`, `React`, `Next.js`), **20 réseaux sociaux**, **8 Chat Pro**, **16 TV CI**, **18 Radios CI**, **27 Médias**, **12 Éducation**, **19 Emploi**, **13 Voyages** et **10 Shopping**.
- **Studio IDE, Toolchains & API locale :** `StudioIdeWorkspace`, détection automatique des moteurs externes (`POST /api/v1/toolchains/ensure`), nouvelles routes fichiers sandboxés (`write`, `duplicate`, `upload-b64`, `raw`) et amélioration du rendu d'icônes PWA macOS HIG.

</details>

<details>
<summary>Voir les nouveautés de la version <code>v1.2.2</code></summary>

- **Correction critique des permissions Tauri v2 (24 commandes débloquées) :** ajout des autorisations ACL manquantes dans `build.rs` et `capabilities/default.json` pour **l'Explorateur de fichiers** (`ext_fs_*`), la **Bibliothèque PDF** (`library_*`) et **BI Studio / Data Engineering** (`de_*`), avec contrôle automatique de parité ACL à chaque compilation Rust.
- **Explorateur de fichiers visible par défaut & connecté dans les 6 extensions :** ouvert automatiquement **en haut** lorsque le panneau est réduit et **à l'extrême droite** lorsqu'il est agrandi.
- **Importations & clic direct fonctionnels partout :** ouverture/indexation directe des PDF (`library_register_path`), chargement instantané des CSV/JSON/TXT/Parquet (`de_parse_file_path`), insertion dans Notes et ajout/lecture dans Audio et Vidéo.
- **Mise à jour automatique macOS fiabilisée :** remplacement via `ditto`, sauvegarde adjacente `${TARGET}.old`, repli privilèges administrateur (`osascript`) et journalisation dans `/tmp/menos-eugene-update.log`.

</details>

<details>
<summary>Voir les nouveautés de la version <code>v1.2.1</code></summary>

- **Touches flèches (`← → ↑ ↓`) dans Google Mode IA :** filet de sécurité DOM compatible `<textarea>`, `<input>`, `contenteditable` et Shadow DOM (plus gestion propre des raccourcis curseur avec modificateur sous macOS).
- **Vraie interface « BI Studio » :** import direct de fichiers structurés (`CSV`, `TSV`, `JSON`, `JSONL`, `NDJSON`, `Parquet`) et non structurés (`TXT`, `MD`, `LOG`), constructeur de tableaux de bord multi-widgets (`KPI`, `Barres`, `Courbe`, `Donut`, `Scatter`, `Tableau`) sans exiger DuckDB (qui reste externe et optionnel).
- **Vraie interface « Bibliothèque PDF » :** boutons visibles **« + Importer PDF »** et **« Téléchargements »**, étagères, modes **Vertical continu** / **Flipbook**, couche texte sélectionnable et lecture vocale (**Sélection**, **Plage de pages**, **Tout**, `0.5×` à `2.5×`).
- **Thèmes Clair/Sombre 100 % synchronisés** sur les variables CSS `--me-*`.
- **Explorateurs de fichiers adaptatifs** : en haut (réduit) et à l'extrême droite (agrandi).
- **Menu « Profil » toujours visible** dans le panneau latéral droit.
- **Icônes PWA macOS HD conformes Apple HIG (`824/1024`)** et logos HD pour les sous-domaines (`Gmail`, `Drive`, `Docs`, `Sheets`, `Slides`, `Calendar`, `Meet`, `Keep`, `WhatsApp`).
- **Mise à jour automatique sans quota** via `latest.json` sur `main`.

</details>

<details>
<summary>Voir les nouveautés de la version <code>v1.2.0</code></summary>

- **Mise à jour automatique en ligne (Accepter / Refuser) :** détection automatique au démarrage, au retour de connexion Internet et toutes les 30 minutes, avec modale claire et remplacement propre de l'ancienne version tout en conservant **100 % des données locales**.
- **Extension « Bibliothèque PDF » (`PDF.js`) :** classement par étagères, scan auto du dossier Téléchargements, modes **Défilement vertical continu** et **Flipbook (double page)**, couche texte sélectionnable et lecture vocale (**sélection**, **plage de pages** ou **document entier**, vitesse `0.5×` à `2.5×`).
- **Explorateur de fichiers partagé (`ExtensionFileExplorer`) :** arborescence sandboxée intégrée dans Data Science, Bibliothèque PDF, Notes, Lecteur Audio et Lecteur Vidéo.
- **Data Engineering léger (DuckDB externe) & « BI Studio » activable :** pipelines **ETL/ELT**, surveillance de dossiers / API REST (reliée au Trousseau Sécurisé), orchestrateur léger en arrière-plan et tableaux de bord BI natifs en SVG. **DuckDB n'est pas embarqué dans le binaire** : Menos-Eugène pilote l'installation DuckDB présente sur l'ordinateur.
- **Exécution silencieuse sous Windows :** zéro fenêtre PowerShell / terminal via `CREATE_NO_WINDOW`.

</details>

---

## Fonctionnalités principales

### 1. Navigation haute performance & Rétro-compatibilité macOS
- **Multi-onglets natifs & Omnibox intelligente :** barre d'onglets fluide, recherche Google/DuckDuckGo/Bing/Qwant/Brave, favoris visuels avec récupération dynamique des favicons.
- **Compatibilité web complète :** configuration réseau et WebView optimisée pour afficher sans blocage **Google Docs, Sheets, Gmail, Gemini, Facebook, WhatsApp Web, GitHub et X**.
- **Mode Data-Safe & HAUTES performances :** mise en veille intelligente des onglets inactifs pour économiser la RAM tout en préservant les sessions actives.
- **Barre inférieure adaptative en 3 paliers :** interface responsive sur une seule ligne (`> 1260px`, `<= 1260px`, `<= 860px`) avec accès complet via le menu `⋮`.

### 2. Bouclier de confidentialité & Filtrage préventif
- **Bloqueur de publicités et traceurs en Rust :** intercepte les domaines publicitaires et trackers tiers en amont avec compteur en temps réel.
- **Filtrage préventif des contenus sensibles :** enforcement SafeSearch (Google, Bing, DuckDuckGo), blocage de domaines adultes et floutage préventif des médias sensibles, désactivable dans *Paramètres → Navigateur & Apparence*.

### 3. Module « Data Science » — Notebook Jupyter `.ipynb` intégré
- **Format standard `.ipynb` (`nbformat 4`) :** créez, nommez, importez, éditez et exportez vos notebooks Jupyter/Colab directement depuis le panneau latéral ou en mode workspace plein écran.
- **Noyau Python persistant universel :** exécute du Python standard ainsi que des entraînements **Machine Learning (`scikit-learn`, `pandas`, `numpy`, `scipy`, `xgboost`, `lightgbm`)** et **Deep Learning (`PyTorch`, `TensorFlow / Keras`)** en conservant vos imports, classes et modèles en RAM entre les cellules.
- **Productivité Jupyter complète :** support de `!pip install` / `python -m pip install`, `%matplotlib inline`, `%time`, `%%time`, graphiques Matplotlib PNG téléchargeables, tableaux DataFrame copiables en CSV, bouton **Stop**, redémarrage du noyau, réparation automatique des dépendances et déport optionnel vers une API GPU distante.

### 4. Éditeur de Notes WYSIWYG & Export PDF UTF-8 natif
- **Prise de notes multi-documents par blocs :** paragraphes formatés (`H1–H4`, gras, italique, alignements), listes, émojis, tableaux à cellules isolées et dispositions côte-à-côte Texte + Image.
- **Glisser-déposer et copier-coller d'images propre :** filtrage automatique des doublons et textes parasites issus du web.
- **Moteur d'export PDF écrit en Rust :** génération directe de fichiers `.pdf` UTF-8 avec tableaux, polices et images intégrées.

### 5. Extensions modulaires, Trousseau sécurisé & API REST Rust
- **Architecture d'extensions agnostiques :** manifeste validé par `serde`, bus d'événements temps réel (SSE/WebSocket) et sandbox micro-frontend isolée.
- **Trousseau chiffré AES-256-GCM :** stockage local sécurisé des identifiants, clés API (`me_live_...`) et jetons plateformes, relié au serveur REST Rust embarqué (`http://127.0.0.1:8787/docs`).
- **Thèmes & Traduction universelle :** bascule instantanée **Clair / Sombre** (avec mode Smart Dark web) et traduction web multi-langues **Original (`Ori`) / Français (`FR`) / English (`EN`)**, synchronisées via **Google / Firebase Auth**.

---

## Guides d'installation par système

### macOS (`Intel x86_64` & `Apple Silicon M1–M4`)
1. Téléchargez le fichier `.dmg` correspondant à votre Mac (`_x64.dmg` pour Intel ou `_aarch64.dmg` pour Apple Silicon).
2. Double-cliquez sur le `.dmg` et glissez **Menos-Eugène** dans le dossier **Applications**.
3. Au premier lancement *(si l'application n'est pas encore signée Apple Developer)* : faites **Clic droit → Ouvrir** sur l'icône dans *Applications*, ou exécutez dans le Terminal :
   ```bash
   xattr -cr /Applications/Menos-Eugène.app
   ```

### Windows 10 / 11 (`x64`)
1. Téléchargez l'installateur `.exe` *(recommandé)* ou `.msi` depuis [`windows-x64/`](./windows-x64/).
2. Lancez l'assistant d'installation. Si Windows SmartScreen s'affiche, cliquez sur **Informations complémentaires → Exécuter quand même**.

### Linux (`x64`)
- **Debian / Ubuntu / Mint (`.deb` — v1.2.3 en attente CI v1.2.4) :**
  ```bash
  sudo apt install ./linux-x64/menos-eugene_1.2.3_amd64.deb
  ```
- **AppImage universel :**
  ```bash
  chmod +x menos-eugene_1.2.3_amd64.AppImage
  ./menos-eugene_1.2.3_amd64.AppImage
  ```

---

## Concepteur & Fondateur

<div align="center">
  <p><strong>Concepteur &amp; Fondateur : KOFFIÉ FABIEN MICHAËL</strong></p>
  <p>Menos-Eugène © 2026 — Tous droits réservés</p>
</div>
