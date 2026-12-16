# mac
Developer setup on Apple Silicon macOS via CLI. Official vendor sources only (no Homebrew), checksums verified, CLIs in `~/.local/bin`, aws/gcloud run in official containers.

## Usage
New Mac:
```
curl -fsSL https://raw.githubusercontent.com/yamaszone/mac/main/bootstrap | bash -s -- all configs
```
Then:
```
./install help
./install k8s cloud vimrc
KUBECTL_VERSION=v1.36.0 ./install -f kubectl
./run health
```
