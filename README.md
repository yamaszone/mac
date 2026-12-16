# mac
Bootstrap a new macOS, mostly relying on official vendor sources without Homebrew.

## Install on a new Mac (no git needed)
One-liner (installs everything; change `DEST` to use another folder):
```
DEST=~/workspace/mac; mkdir -p "$DEST" && curl -fsSL https://github.com/yamaszone/mac/archive/refs/heads/main.tar.gz | tar xz --strip-components 1 -C "$DEST" && "$DEST/install" all configs
```
Or from a ZIP:
1. Download https://github.com/yamaszone/mac/archive/refs/heads/main.zip (GitHub: Code → Download ZIP).
2. Move the unpacked `mac-main` folder to `~/workspace/mac` and run:
   ```
   cd ~/workspace/mac && ./install all configs
   ```

Keep the folder: configs are symlinked to it. `xcode` (installed first) provides git; a Command Line Tools dialog will ask you to click Install.

## Install with git
```
curl -fsSL https://raw.githubusercontent.com/yamaszone/mac/main/bootstrap | bash -s -- all configs
```
Clones (or updates) `~/workspace/mac` and runs `./install`. To override source destination:
```
curl -fsSL https://raw.githubusercontent.com/yamaszone/mac/main/bootstrap | DEST=/tmp/mac bash -s -- all configs
```

## Usage
```
cd ~/workspace/mac
./install help
./install k8s cloud vimrc
KUBECTL_VERSION=v1.36.0 ./install -f kubectl
./run health
```

## Targets
```
$ ./install
Usage: ./install [-f] <target>...
Tools (skipped if installed, -f to uninstall and reinstall clean):
	 all		: All tools.
	 core		: xcode
	 dev		: docker gh vscode ack
	 k8s		: kubectl minikube
	 cloud		: terraform aws gcloud (aws, gcloud run in containers)
	 ai		: ollama claude
Configs:
	 configs	: All configs.
	 dotfiles	: bashrc vimrc gitconfig
	 bashrc		: bash PATH, history, completion, prompt, aliases. Makes bash the login shell.
	 zshrc		: zsh PATH, history, completion, prompt, aliases.
	 vimrc		: Vim settings; follows macOS light/dark.
	 gitconfig	: Git defaults and aliases. Identity via GIT_NAME, GIT_EMAIL.
	 vscode-settings: VS Code settings and extensions.
Pin versions: KUBECTL_VERSION, MINIKUBE_VERSION, TERRAFORM_VERSION, GH_VERSION, ACK_VERSION.
```
