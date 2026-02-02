#!/bin/bash

# Update and install dependencies (curl and git are required for mise)
# We check for apt-get (Debian/Ubuntu) or apk (Alpine)
if command -v apt-get &> /dev/null; then
    sudo apt-get update && sudo apt-get install -y curl git
elif command -v apk &> /dev/null; then
    sudo apk add --no-cache curl git
fi

# Install mise
# This installs the binary to ~/.local/bin/mise
curl https://mise.run | sh

# Configure shells to activate mise
# Using >> to append to config files ensuring it loads on new sessions

# For Bash
if [ -f ~/.bashrc ]; then
    echo 'eval "$(~/.local/bin/mise activate bash)"' >> ~/.bashrc
else
    echo 'eval "$(~/.local/bin/mise activate bash)"' > ~/.bashrc
fi

# For Zsh
if [ -f ~/.zshrc ]; then
    echo 'eval "$(~/.local/bin/mise activate zsh)"' >> ~/.zshrc
else
    echo 'eval "$(~/.local/bin/mise activate zsh)"' > ~/.zshrc
fi

# Attempt to activate in the current shell context if sourced
if [ -n "$BASH_VERSION" ]; then
    eval "$(~/.local/bin/mise activate bash)"
    echo "Mise installed and activated for Bash session."
elif [ -n "$ZSH_VERSION" ]; then
    eval "$(~/.local/bin/mise activate zsh)"
    echo "Mise installed and activated for Zsh session."
else
    echo "Mise installed. Please run 'source ~/.bashrc' (or ~/.zshrc) or restart your terminal to activate."
fi
