# Plasma

https://wiki.archlinux.org/title/KDE
https://community.kde.org/Distributions/Packaging_Recommendations

## Plasma Login Manager

```
pacman -Syu plasma-login-manager
systemctl enable plasmalogin.service
```

## Background Couleur
```
#242526
```

## HDPI

https://wiki.archlinux.org/title/HiDPI#KDE_Plasma

```
echo 'PLASMA_USE_QT_SCALING=1' >> /etc/environment
```