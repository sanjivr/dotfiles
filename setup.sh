os=$(uname | tr '[:upper:]' '[:lower:]')
git submodule update --init

# zsh
ln -sf `pwd`/oh-my-zsh          ~/.oh-my-zsh
ln -sf `pwd`/shell/aliases.zsh  ~/.oh-my-zsh/custom/aliases.zsh
ln -sf `pwd`/shell/zshenv       ~/.zshenv
ln -sf `pwd`/shell/zshrc        ~/.zshrc

# XDG_CONFIG
ln -sf `pwd`/tmux               ~/.config/
ln -sf `pwd`/git                ~/.config/
ln -sf `pwd`/vim                ~/.config/
ln -sf `pwd`/sway               ~/.config/
ln -sf `pwd`/i3status           ~/.config/
ln -sf `pwd`/terminal-colors.d  ~/.config/
ln -sf `pwd`/alacritty          ~/.config/
ln -sf `pwd`/fastfetch          ~/.config/
ln -sf `pwd`/atuin              ~/.config/
ln -sf `pwd`/starship           ~/.config/

mkdir -p ~/.local/bin
for i in `ls bin`;
do
    ln -sf `pwd`/bin/$i ~/.local/bin/
done

# ssh
if [ -d ~/Dropbox/System/Unix/ssh ]
then
    rm -rf ~/.ssh
    ln -sf ~/Dropbox/System/Unix/ssh/ ~/.ssh
else    
    ln -sf `pwd`/ssh/rc      ~/.ssh/rc
    echo "COPY SSH KEYS Manually"
fi
ln -sf ~/.ssh/authorized_keys   ~/.ssh/authorized_keys2

# gpg
if [ -d ~/Dropbox/System/Unix/gnupg ]
then
    rm -rf ~/.gnupg
    ln -sf ~/Dropbox/System/Unix/gnupg ~/.gnupg
fi

mkdir -p ~/.gnupg
ln -sf `pwd`/gnupg/gpg.conf ~/.gnupg/
ln -sf `pwd`/gnupg/gpg-agent-${os}.conf ~/.gnupg/gpg-agent.conf

echo "On a new host:"
echo "> Change shell to zsh via either chsh or /etc/passwd"
