# zsh
rm -f ~/.oh-my-zsh
rm -f ~/.zshenv
rm -f ~/.zshrc

# XDG_CONFIG
rm -f ~/.config/tmux
rm -f ~/.config/git
rm -f ~/.config/vim
rm -f ~/.config/sway
rm -f ~/.config/i3status
rm -f ~/.config/terminal-colors.d
rm -f ~/.config/alacritty
rm -f ~/.config/fastfetch
rm -f ~/.config/atuin
rm -f ~/.config/starship

for i in `ls bin`;
do
    rm ~/.local/bin/$i
done

rm -f ~/.ssh/rc
rm -rf ~/.gnupg

rm -f ~/.gnupg/gpg.conf
rm -f ~/.gnupg/gpg-agent.conf
