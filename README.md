# Bible Quiz – Linux Computer App

A free Bible quiz for your Linux computer: 1,338 questions from the 66 books of the Bible.

## 🐧 [DOWNLOAD FOR LINUX (click here)](https://github.com/RomuloCSR/bible-quiz-linux-app/releases/latest/download/BibleQuiz-Linux.tar.gz)

**Free • No ads • Works without internet • No password needed • Always the newest version**

**Share it:** copy this link and send it:

```
https://github.com/RomuloCSR/bible-quiz-linux-app/releases/latest/download/BibleQuiz-Linux.tar.gz
```

---

## How to use (Ubuntu 24.04 or newer)

1. Click **DOWNLOAD FOR LINUX** above. The file `BibleQuiz-Linux.tar.gz` is downloaded.
2. In the *Downloads* folder, right-click the file → **Extract Here**.
3. Open the `BibleQuiz` folder and **double-click** `bible-quiz` (if it asks, choose **Run**).
4. **To add it to the applications menu** (no password): right-click `install-menu.sh` → **Run as a Program**. Then look for **Bible Quiz** in the menu.

> **If it does not open**, open the Terminal and run this once (it asks for the computer password):
> `sudo apt install -y libwebkit2gtk-4.1-0`
>
> If it says the file is not executable, in the Terminal, inside the `BibleQuiz` folder:
> `chmod +x bible-quiz install-menu.sh uninstall.sh`

**To remove it from the menu and the computer**, in the Terminal: `~/.local/share/bible-quiz-app/uninstall.sh`

### Is it safe?

Yes. Linux may ask before you run a program you downloaded. That is normal for any downloaded program.

* `install-menu.sh` asks for no password and only touches your own folder (`~/.local/share`).
* It works without internet and collects no data.
* All the code is open on this page, so anyone can check it.

---

## What the app does

* **1,338 questions** from the 66 books of the Bible.
* Play **All**, **Old Testament**, **New Testament** or **by book**.
* **3 answers** and one is right. If you are unsure, the **hint** shows the verse.
* After you answer, read the **verse** and the **lesson**.
* **Final score** at the end of each round and a next challenge, always a little bigger.
* Questions are drawn **without repeats**, and your progress is saved on the computer.
* **4 colors** and **light or dark** mode.
* **Recommend the app** button copies the invitation to paste in WhatsApp or email.
* **Bible text:** WEB, a public domain Bible in modern English ([ebible.org](https://ebible.org/)).
* **Free, no ads, no sign-up, no data collected, and it works without internet.**

## Links

* **Play online:** [biblialivre.app.br/bible-quiz](https://www.biblialivre.app.br/bible-quiz/)
* **Bible Quiz for Android phones:** [bible-quiz-android-app-apk](https://github.com/RomuloCSR/bible-quiz-android-app-apk)
* **Bible Quiz for Windows:** [bible-quiz-windows-app](https://github.com/RomuloCSR/bible-quiz-windows-app)

**Found an error?** Please report it only in the [Issues](https://github.com/RomuloCSR/bible-quiz-linux-app/issues) tab. Write the book, the question and what is wrong.

**Voluntary donations to the ministry via PayPal:** rocosari@gmail.com

---

## For developers

Everything the app needs is in this repository; nothing is read from other folders.

| Folder / file | What it is |
|---|---|
| `ui/` | the quiz screen (HTML, CSS and JavaScript); `ui/dados/perguntas.js` is generated, do not edit it by hand |
| `linux/src/app_linux.c` | the Linux window (GTK 3 + WebKitGTK 4.1) that opens `ui/index.html` |
| `linux/compilar.sh` / `linux/empacotar.sh` | build `bible-quiz` / make `release-1.0/BibleQuiz-Linux.tar.gz` |
| `linux/instalar-menu.sh` / `linux/desinstalar.sh` | in the package: `install-menu.sh` / `uninstall.sh` |
| `linux/testar-wslg.sh` | test in WSLg: opens each screen, saves a screenshot, tests install and uninstall |
| `dados/perguntas-en/` | the questions, one JSON file per book (01-GEN to 66-REV) |
| `dados/site/` | `livros.js` (book names) and `todas.js` (verse reference and text), copied from the site |
| `ferramentas/gerar_dados.py` / `ferramentas/conferir_dados.py` | make / check `ui/dados/perguntas.js` from `dados/` |
| `ferramentas/gerar-icones.ps1` | copies `ui/imagens/icone.png` to `linux/bible-quiz.png` |
| `ferramentas/teste-sorteio.html` | test of the question draw and the screen flow (open it in a browser) |

**Build and check** (in the repository root; on Windows through WSL Ubuntu). Needs once:
`sudo apt install -y build-essential pkg-config libwebkit2gtk-4.1-dev`

```powershell
wsl -e sh -c "python3 -B ferramentas/gerar_dados.py && python3 -B ferramentas/conferir_dados.py"
wsl -e bash linux/empacotar.sh
wsl -e bash linux/testar-wslg.sh
```

The check must say `RESULTADO: OK, iguais`. The package goes to `release-1.0/BibleQuiz-Linux.tar.gz` and the screenshots to
`release-1.0/_capturas/` (both outside git). The app keeps its data in `~/.local/share/bible-quiz`.

## License

The code and the questions are under the [GNU GPL v3](LICENSE). The Bible verses come from a public domain text.
