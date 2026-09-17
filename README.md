# README.md

This README is for the dotfiles project; It lives in $HOME because the dotfiles folder is a bare git repository.
And the working directory is $HOME.

# Setup
Currently, the setup process is manual. Here are the steps to set up the dotfiles on a new machine:
```zsh
git clone --bare git@github.com:YOURNAME/dotfiles.git ~/.dotfiles
alias dot='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
dot config --local status.showUntrackedFiles no
dot checkout
```

If there are dotfiles that would be overwritten by the checkout, back them up first:
```zsh
mkdir -p ~/.dotfiles-backup
dot checkout 2>&1 | grep -E "\s+\." | awk '{print $1}' | xargs -I{} mv {} ~/.dotfiles-backup/{}
dot checkout
```

# What's included
- Neovim configuration
    - mapped 'jj' to Esc (you still need an Esc key cuz this doesn't work in COMMAND mode)
- Tmux configuration
    - Removed Ctrl-t for a pop-up window that Rad Lecture had; just didn't use it very much
- Karabiner-Elements configuration
    - swapped Caps Lock and Escape
    - swapped the fn/Globe key with Control
- keycastr: used to show keystrokes on screen during screencasts
- WezTerm configuration
- herdr configuration

Note: You will need to install nerdfonts on your system and terminal (eg, iTerm, ghostty, alacritty, etc)

## Sources

1. [MrJakob's Playlist on Neovim Setup](https://www.youtube.com/playlist?list=PLy68GuC77sURrnMNi2XR1h58m674KOvLG)
2. [The Rad Lectures](https://www.youtube.com/watch?v=cdAMq2KcF4w)
3. [Kun Chen Agentic Setup](https://github.com/kunchenguid/dotfiles)
