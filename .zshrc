# Homebrew Apple Silicon Environment (ensures /opt/homebrew takes precedence)
if [ -f "/opt/homebrew/bin/brew" ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

export NVM_DIR="$HOME/.nvm"
# Fast path addition for default Node version (zero-latency node/npm availability)
if [ -d "$NVM_DIR/versions/node" ]; then
  DEFAULT_NODE="$(ls -d "$NVM_DIR"/versions/node/* 2>/dev/null | tail -n 1)"
  [ -d "$DEFAULT_NODE/bin" ] && export PATH="$DEFAULT_NODE/bin:$PATH"
fi

# Lazy load full NVM only when nvm command is explicitly invoked
nvm() {
  unset -f nvm
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
  nvm "$@"
}



# Added by Antigravity CLI installer
export PATH="/Users/ricardo/.local/bin:$PATH"
source "$HOME/google-cloud-sdk/path.zsh.inc"
source "$HOME/google-cloud-sdk/completion.zsh.inc"
source "$HOME/google-cloud-sdk/path.zsh.inc"
genxai() {
  OPENAI_API_KEY="$(/opt/homebrew/bin/python3 -c 'import json; print(json.load(open("/Users/ricardo/.qwen/settings.json"))["env"]["OLLAMA_API_KEY"])')" \
  /Users/ricardo/.nvm/versions/node/v22.23.2/bin/qwen \
    --approval-mode default \
    --auth-type openai \
    --model gemma4:31b-cloud \
    --openai-base-url http://127.0.0.1:11434/v1 \
    "$@"
}
alias minime="cd ~/gemini-control-plane && source .venv/bin/activate && python minime.py"

# Added by Antigravity IDE
export PATH="/Users/ricardo/.antigravity-ide/antigravity-ide/bin:$PATH"
export PATH="$HOME/.local/bin:/Library/Frameworks/Python.framework/Versions/3.14/bin:$PATH"

# Apple Silicon M2 Hardware Optimizations
export CFLAGS="-mcpu=apple-m2 -O3"
export CXXFLAGS="-mcpu=apple-m2 -O3"
export RUSTFLAGS="-C target-cpu=native"
export PYTORCH_ENABLE_MPS_FALLBACK=1
export NODE_OPTIONS="--max-old-space-size=4096"

# Homebrew Performance & Privacy (no telemetry, no multi-second update pauses)
export HOMEBREW_NO_ANALYTICS=1
export HOMEBREW_NO_AUTO_UPDATE=1

# Python Real-Time Unbuffered Output
export PYTHONUNBUFFERED=1



alias sos='kill -9 $(jobs -p) 2>/dev/null; pkill -9 -P $$ 2>/dev/null; stty sane; reset; exec zsh -l'

# Sovereign Non-Point-of-Focus Shell Invariant
setopt interactivecomments

# opencode
export PATH=/Users/ricardo/.opencode/bin:$PATH
export GOOGLE_CLOUD_LOCATION="us-central1"
export VERTEX_LOCATION="us-central1"

# Switch OpenCode across any of your 72 GCP projects (e.g.: gcpuse sovzero)
gcpuse() {
  export GOOGLE_CLOUD_PROJECT="$1"
  gcloud config set project "$1"
  gcloud auth application-default set-quota-project "$1" 2>/dev/null
  echo "Switched OpenCode & gcloud to project: $1"
}
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/ricardo/.docker/completions $fpath)
autoload -Uz compinit
(( ${+_comps[docker]} )) || compinit
# End of Docker CLI completions
export AGY_ADC_AUTH=true
export GOOGLE_CLOUD_LOCATION=global
consult() { python3 ~/library/adapter.py consult "$@"; }
export GAMCFGDIR="$HOME/GAMConfig"
alias gam="$HOME/bin/gam7/gam"
export GAMCFGDIR="$HOME/GAMConfig"
alias gam="$HOME/bin/gam7/gam"

alias gam="/Users/ricardo/bin/gam7/gam"
export AGY_ADC_AUTH=1
