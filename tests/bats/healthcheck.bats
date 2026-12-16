#!/usr/bin/env bats

setup(){ export PATH="${BIN_DIR:-$HOME/.local/bin}:$PATH"; }

@test "xcode" { run xcode-select -p; [ "$status" -eq 0 ]; }
@test "docker" { run docker --version; [ "$status" -eq 0 ]; }
@test "gh" { run gh --version; [ "$status" -eq 0 ]; }
@test "vscode" { run code --version; [ "$status" -eq 0 ]; }
@test "ack" { run ack --version; [ "$status" -eq 0 ]; }
@test "kubectl" { run kubectl version --client; [ "$status" -eq 0 ]; }
@test "minikube" { run minikube version; [ "$status" -eq 0 ]; }
@test "terraform" { run terraform version; [ "$status" -eq 0 ]; }
@test "aws" { run aws --version; [ "$status" -eq 0 ]; }
@test "gcloud" { run gcloud --version; [ "$status" -eq 0 ]; }
@test "ollama" { run ollama --version; [ "$status" -eq 0 ]; }
@test "claude" { run claude --version; [ "$status" -eq 0 ]; }
