#!/usr/bin/env bash
set -e

echo "=== Development Environment Setup ==="

# Install zsh
if ! command -v zsh &> /dev/null; then
    echo "Installing zsh..."
    sudo apt-get update && sudo apt-get install -y zsh
fi

# Install zoxide
if ! command -v zoxide &> /dev/null; then
    echo "Installing zoxide..."
    curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
fi

# Configure zsh - only if .zshrc doesn't exist
if [ ! -f ~/.zshrc ]; then
    echo "Creating .zshrc..."
    cat > ~/.zshrc << 'EOF'
# Path
export PATH="$HOME/.local/bin:$PATH"

# Prompt showing current directory
PROMPT='%F{cyan}%~%f %# '

# Enable completion system
autoload -Uz compinit
compinit

# Tab completion options
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY

# Initialize zoxide
eval "$(zoxide init zsh)"
EOF
else
    echo "✓ .zshrc already exists (skipping)"
fi

# Auto-start zsh from bash
if ! grep -q "exec zsh" ~/.bashrc 2>/dev/null; then
    echo '' >> ~/.bashrc
    echo '# Auto-start zsh' >> ~/.bashrc
    echo 'exec zsh' >> ~/.bashrc
fi

# Configure git
echo "Configuring git..."
git config --global user.name "SebbeJohansson"
git config --global user.email "sebbe.johansson1995@gmail.com"
git config --global init.defaultBranch main

# Generate SSH key
if [ ! -f ~/.ssh/id_ed25519 ]; then
    echo "Generating SSH key..."
    ssh-keygen -t ed25519 -C "sebbe.johansson1995@gmail.com" -f ~/.ssh/id_ed25519 -N ""
    
    # Start ssh-agent and add key
    eval "$(ssh-agent -s)"
    ssh-add ~/.ssh/id_ed25519
    
    echo ""
    echo "✓ SSH key generated!"
else
    echo "✓ SSH key already exists"
fi

echo ""
echo "Add this public key to GitHub and Azure DevOps:"
echo "----------------------------------------"
cat ~/.ssh/id_ed25519.pub
echo "----------------------------------------"
echo ""
echo "GitHub: https://github.com/settings/ssh/new"
echo "Azure DevOps: https://dev.azure.com/[org]/_usersSettings/keys"

echo ""
echo "✓ Setup complete!"
echo "Close and reopen your terminal to start using zsh"