```bash
pvcreate /dev/sdb
vgcreate vg_web /dev/sdb
lvcreate -L 10G -n lv_assets vg_web
mkfs.ext4 /dev/vg_web/lv_assets
mount /dev/vg_web/lv_assets /var/www/assets
```
