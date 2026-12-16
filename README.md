# mac
Developer setup on Apple Silicon macOS via CLI. Official vendor sources only (no Homebrew), checksums verified, CLIs in `~/.local/bin`, aws/gcloud run in official containers.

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
