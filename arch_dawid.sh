parted -s /dev/sda mklabel gpt
parted -s /dev/sda mkpart primary 1MiB 2GiB
parted -s /dev/sda set 1 esp on
sleep 5
parted -s /dev/sda mkpart primary 2100MiB 15GiB
sleep 5
mkfs.ext4 /dev/sda2
sleep 5
mkfs.fat -F 32 /dev/sda1
sleep 2
mount /dev/sda2 /mnt
sleep 2
mount --mkdir /dev/sda1 /mnt/boot
yes | pacman -Sy archlinux-keyring
sleep 5
pacman-key --init
pacman-key --populate archlinux
sleep 5
yes | pacstrap -K /mnt base linux linux-firmware nano base-devel git networkmanager kitty firefox ly plasma-meta grub efibootmgr
genfstab -U /mnt >>/mnt/etc/fstab
ln -sf /usr/share/zoneinfo/Europe/etc/Warsaw | arch-chroot /mnt
hwclock --systohc | arch-chroot /mnt
echo pl_PL.UTF-8 UTF-8 >>/etc/locale.gen | arch-chroot /mnt
locale-gen | arch-chroot /mnt
echo LANG=en_US.UTF-8 >>/etc/locale.conf | arch-chroot /mnt
echo KEYMAP=pl >>/etc/vconsole.conf | arch-chroot /mnt
echo linux_zad >>/etc/hostname | arch-chroot /mnt
arch-chroot /mnt bash -c "echo haslo | passwd --stdin"
arch-chroot /mnt bash -c "grub-install --target=x86_64-efi --efi-directory=/boot --bootloader-id=GRUB && grub-mkconfig -o /boot/grub/grub.cfg"
sleep 2
arch-chroot /mnt bash -c "grub-mkconfig -o /boot/grub/grub.cfg"
sleep 2
reboot
