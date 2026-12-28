```bash
pvcreate /dev/sdb
vgcreate vg_web /dev/sdb
lvcreate -L 10G -n lv_assets vg_web
mkfs.ext4 /dev/vg_web/lv_assets
mount /dev/vg_web/lv_assets /var/www/assets
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_web/lv_assets (10G) at /var/www/assets` was missing. Creating/mounting the target volume satisfies the storage specification.
