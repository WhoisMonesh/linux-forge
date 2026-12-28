```bash
pvcreate /dev/sdb
vgcreate vg_app /dev/sdb
lvcreate -L 5G -n lv_data vg_app
mkfs.ext4 /dev/vg_app/lv_data
mount /dev/vg_app/lv_data /srv/app-data
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_app/lv_data (5G) at /srv/app-data` was missing. Creating/mounting the target volume satisfies the storage specification.
