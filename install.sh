#!/bin/bash
# install.sh — deploy pi-dots dotfiles on a new machine
# Usage: bash install.sh

set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
echo "Installing pi-dots from: $REPO_DIR"

# .emacs
if [ -f "$HOME/.emacs" ] && [ ! -L "$HOME/.emacs" ]; then
    echo "Backing up existing .emacs -> .emacs.orig"
    mv "$HOME/.emacs" "$HOME/.emacs.orig"
fi
ln -sf "$REPO_DIR/.emacs_simple" "$HOME/.emacs"
echo "  .emacs -> $REPO_DIR/.emacs_simple"

# .bash_aliases
if [ -f "$HOME/.bash_aliases" ] && [ ! -L "$HOME/.bash_aliases" ]; then
    echo "Backing up existing .bash_aliases -> .bash_aliases.orig"
    mv "$HOME/.bash_aliases" "$HOME/.bash_aliases.orig"
fi
ln -sf "$REPO_DIR/.bash_aliases_simple" "$HOME/.bash_aliases"
echo "  .bash_aliases -> $REPO_DIR/.bash_aliases_simple"

# .gitconfig (copy template if no gitconfig exists yet)
if [ ! -f "$HOME/.gitconfig" ]; then
    cp "$REPO_DIR/.gitconfig.template" "$HOME/.gitconfig"
    echo "  .gitconfig copied from template — edit with your name/email"
else
    echo "  .gitconfig already exists, skipping"
fi

# ~/bin scripts
mkdir -p "$HOME/bin"
ln -sf "$REPO_DIR/bin/git_commit.py" "$HOME/bin/git_commit"
echo "  bin/git_commit -> $REPO_DIR/bin/git_commit.py"

echo ""
echo "Done. Open a new shell or run: source ~/.bash_aliases"
