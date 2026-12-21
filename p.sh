# 1. Bloquear nouveau
echo -e "blacklist nouveau\noptions nouveau modeset=0\nalias nouveau off" | sudo tee /etc/modprobe.d/blacklist-nouveau.conf
sudo update-initramfs -u

# 2. Instalar driver
sudo apt update && sudo apt install -y nvidia-driver nvidia-smi

# 3. Fix pantalla negra (GRUB)
sudo sed -i 's/GRUB_CMDLINE_LINUX_DEFAULT="quiet splash"/GRUB_CMDLINE_LINUX_DEFAULT="quiet splash nvidia-drm.modeset=1"/' /etc/default/grub
sudo update-grub

# 4. Reiniciar
sudo reboot   
