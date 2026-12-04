# Mac quick start (for a Windows user)

Short cheat sheet for this workspace. Terminal on the Mac = **zsh** (VS Code: `` Ctrl+` `` opens it).

## 1. The four Python words

| Word | What it is | Here |
|---|---|---|
| **Python** | The interpreter itself | python.org 3.14 (`python` / `python3`) |
| **venv** | A folder with its own Python + packages | `~/.venvs/experiments_agents` (outside OneDrive) |
| **pip** | Installs packages *into the active Python/venv* | `python -m pip ...` |
| **Kernel** | The Python a `.ipynb` notebook runs on | "Python (experiments_agents)" = same venv |

Conda is not needed. Rule of thumb: **activate the venv first, then everything (`python`, `pip`) uses it.**

## 2. Python: Windows vs Mac

| Task | Windows (PowerShell) | Mac (zsh) |
|---|---|---|
| Activate env | `.\Env_Setup\.venvs\experiments_agents\Scripts\Activate.ps1` | `source ~/.venvs/experiments_agents/bin/activate` |
| Leave env | `deactivate` | `deactivate` |
| Which Python? | `where python` | `which python` |
| Version | `python --version` | `python --version` |
| Run a script | `python .\my_script.py` | `python my_script.py` |
| List packages | `pip list` | `python -m pip list` |
| Package details | `pip show pandas` | `python -m pip show pandas` |
| Install package | `pip install x` | `python -m pip install x` |
| Without activating | `...\Scripts\python.exe x.py` | `~/.venvs/experiments_agents/bin/python x.py` |

Shortcut (in `~/.zshrc`): `agents_env` activates the venv. It works like `conda activate base`.

Typing just `python` opens the interactive Python prompt (`>>>`). Leave it with `exit()` or Ctrl+D.

Daily routine (once per terminal tab):

```zsh
agents_env                                     # prompt now starts with (experiments_agents)
which python                                   # should show ~/.venvs/experiments_agents/bin/python
python -m pip list                             # about 163 packages
python -m pip show pandas
cd ~/Library/CloudStorage/OneDrive-ExampleCorp/My\ Workspace/Env_Setup/verification
python quick_demo.py                           # should end with the green SUCCESS line
deactivate                                     # switch off when done
```

Without `agents_env`, `python` is the plain system 3.14 with only `pip`, so `import numpy` fails.

The prompt shows `(experiments_agents)` when the env is active. If `pip` says "command not found", the env
is not active. Use `python -m pip` because it always targets the Python you are running.

**VS Code:**
- `.py` files: run **Python: Select Interpreter** and choose `~/.venvs/experiments_agents/bin/python`, then press ▶.
- Notebooks: use **Select Kernel** at the top right and choose **Python (experiments_agents)**.

## 3. Terminal basics

| Task | Windows | Mac |
|---|---|---|
| Where am I | `pwd` / `cd` | `pwd` |
| List files (incl. hidden) | `dir` / `ls -Force` | `ls -la` |
| Go to workspace | `cd "...\My Workspace"` | `cd ~/Library/CloudStorage/OneDrive-ExampleCorp/My\ Workspace` |
| Open folder in Explorer/Finder | `explorer .` | `open .` |
| Open file with default app | `start file.pdf` | `open file.pdf` |
| Path separator | `\` | `/` |
| Home folder | `$HOME` / `C:\Users\me` | `~` = `/Users/your.name` |
| Clear screen | `cls` | `clear` (or ⌘K) |
| Stop a running command | `Ctrl+C` | `Ctrl+C` |
| Run as admin | "Run as administrator" | `sudo ...` (needs Privileges window) |
| Shell settings file | `$PROFILE` | `~/.zshrc` |

Finder hides dot-folders (`.venvs`, `.git`). Press **⌘⇧.** to show or hide them.
Tab completes paths, and ↑ recalls the last command.

## 3b. PATH: where the terminal looks for commands

PATH is a list of folders. When you type `git` or `python`, zsh searches these folders **top to bottom** and runs the first match.

```zsh
echo $PATH | tr ':' '\n'    # show PATH, one folder per line
which -a python3            # every match, in order (first one wins)
type python                 # also shows aliases (python -> python3)
```

| Folder | What it is |
|---|---|
| `~/.venvs/experiments_agents/bin` | Only while the venv is active (`agents_env`). Put first, so `python`/`pip` = venv |
| `~/.local/bin` | Your own no-admin tools (e.g. `gh`). Added in `~/.zshrc` |
| `~/.corp/bin` | Company tool (`corp-token`), added to `~/.zshrc` by its installer |
| `/usr/local/bin` | Installed apps for all users. Python 3.14 links live here |
| `/usr/bin`, `/bin` | macOS built-ins (`ls`, `cd`, `git` shim, Apple's old Python 3.9). Read-only, don't touch |
| `/usr/sbin`, `/sbin` | macOS admin/system tools |
| `/System/Cryptexes/...`, `/var/run/com.apple.security.cryptexd/...` | macOS internal (sealed system updates). Ignore |
| `/pkg/env/global/bin` | Added by company device management. Ignore |
| `/Applications/Privileges.app/...` | Company admin-rights tool (the 15-minute window) |
| `.../debugpy/...`, `.../copilot-chat/debugCommand`, `.../copilot-shim` | Added by VS Code only inside its terminal (Python debugger, Copilot). Ignore |

To add a folder permanently, put `export PATH="<folder>:$PATH"` in `~/.zshrc`, then open a new tab
(or run `source ~/.zshrc`). Changes apply only to **new** terminals.

## 4. Git and GitHub

Git is installed by the **Command Line Tools**, so Xcode and Git Bash are not needed.
- `gh` (the GitHub command-line tool) is in `~/.local/bin`.
- Your login is stored in the macOS Keychain.
- Account: `your-github-user`. **Never push to the company enterprise org (e.g. `corp-enterprise`).**

**One-time setup (already done)**
```zsh
git config --global user.name "Your Name"
git config --global user.email "your.name@example.com"
git config --global init.defaultBranch main
gh auth login                    # GitHub.com > HTTPS > Yes > Login with a web browser
gh auth setup-git                # lets git use the gh login (no password prompts)
gh auth status                   # check: logged in as your-github-user
```

**New project to GitHub (once per project)**
```zsh
cd "<project folder>"
git init                                     # start history (creates hidden .git)
echo ".DS_Store" > .gitignore                # never commit Mac Finder files
git add .  &&  git status                    # stage and check what goes in
git commit -m "First version"
gh repo create <name> --private --source=. --remote=origin --push
gh repo view --web                           # open it in the browser
```

**Daily loop**
```zsh
git status                      # what changed (?? new, M modified)
git diff <file>                 # exact changes (q to exit)
git add <file>                  # or: git add .
git commit -m "What and why"
git push                        # upload
git pull                        # download changes made elsewhere (e.g. edits on github.com)
git log --oneline -10           # history
git remote -v                   # where it pushes to
# another way  
git add .gitignore && git commit -m "Ignore local design references" && git push
```

**Make a repo public (visible to anyone on the internet; check the content first)**
```zsh
gh repo edit --visibility public --accept-visibility-change-consequences
gh repo edit --visibility private --accept-visibility-change-consequences   # undo
```

**Optional: GitHub Pages web address (only if you want the HTML hosted; needs a public repo on free plans)**
```zsh
gh api -X POST repos/{owner}/{repo}/pages -f "source[branch]=main" -f "source[path]=/"
gh api repos/{owner}/{repo}/pages --jq .html_url   # the address (live after ~1 min)
gh api -X DELETE repos/{owner}/{repo}/pages         # switch Pages off again
```
Pages opens `index.html` first; without one it shows the README. For a single-file app, rename it:
`git mv my_app.html index.html`.

`--jq .html_url` filters GitHub's JSON reply down to one field (`jq` = JSON query tool, built into `gh`).
`{owner}/{repo}` is filled in automatically when you run this inside the project folder.

| Windows habit | Mac |
|---|---|
| Git Bash / GitHub Desktop | Terminal (zsh) + `gh`, or the VS Code Source Control view (⌃⇧G) |
| Credential Manager | Keychain (via `gh auth setup-git`) |

Repos synced from Windows have `core.fileMode=false`, so file-permission flips are ignored.
Repos live inside OneDrive. Edit them on one machine only. If you see a `-<device-name>` file, stop and check.

## 5. MCP (tool connections for Copilot)

You don't run MCP servers yourself. VS Code and Copilot start them when a chat needs them.

| Task | VS Code (⌘⇧P = Command Palette) | Copilot CLI (terminal) |
|---|---|---|
| View the list | **MCP: List Servers** | `cat ~/.copilot/mcp-config.json` |
| Add one | **MCP: Add Server** (or Extensions view, search `@mcp`) | Inside `copilot`: `/mcp add` |
| Edit | **MCP: Open User Configuration** (`mcp.json`) | `open -e ~/.copilot/mcp-config.json` |
| Start / stop / logs | **MCP: List Servers** → pick server → Start, Stop or Show Output | Inside `copilot`: `/mcp` |
| Access / tokens | VS Code prompts for tokens on first start (stored in the Keychain); **MCP: Reset Cached Tools** if tools are stale. In chat, the 🔧 tools icon turns individual tools on or off | Tokens/sign-in prompted on first use |

Current servers:
- VS Code: Apify (needs your token).
- Copilot CLI: draw.io and GitHub.

## 6. Handy

- `python -c "import sys; print(sys.executable)"`: shows which Python is actually running.
- `history | tail -20`: shows your recent commands.
- ⌘Space opens Spotlight, which is the fastest way to open any app.
