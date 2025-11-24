#!/data/data/com.termux/files/usr/bin/bash
# Abhijeet Ultra OS – Permanent Super Fast Mode

echo "[SYSTEM] Loading Abhijeet Ultra OS…"

mkdir -p $HOME/.abhijeet-ultra
echo "installed=yes" > $HOME/.abhijeet-ultra/status

termux-change-repo --default
echo "repo_set=grimler" > $HOME/.abhijeet-ultra/repo

pkg update -y
pkg upgrade -y
pkg autoclean
pkg clean

pkg install -y git curl wget aria2 python proot zsh tar

echo "nameserver 1.1.1.1" > $PREFIX/etc/resolv.conf
echo "nameserver 8.8.8.8" >> $PREFIX/etc/resolv.conf

echo "dns=cloudflare" > $HOME/.abhijeet-ultra/dns

git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/.p10k

cat >> ~/.zshrc << EOF
source ~/.p10k/powerlevel10k.zsh-theme
ulimit -n 20480
export LC_ALL=C
export LANG=C
export TZ=Asia/Kolkata
if [ -f \$HOME/.abhijeet-ultra/status ]; then
    echo "[Abhijeet Ultra OS Active]"
fi
EOF

chsh -s zsh

dd if=/dev/zero of=$PREFIX/swapfile bs=1M count=3072
mkswap $PREFIX/swapfile
swapon $PREFIX/swapfile

echo "swapon $PREFIX/swapfile" >> ~/.zshrc
echo "swap=3072MB" > $HOME/.abhijeet-ultra/swap

cat > $HOME/.abhijeet-ultra/autorun.sh << EOF
#!/bin/bash
echo "[AUTO] Restoring Abhijeet Ultra System…"
swapon $PREFIX/swapfile
EOF

chmod +x $HOME/.abhijeet-ultra/autorun.sh

echo "[DONE] Abhijeet Ultra OS Installed Permanently."
