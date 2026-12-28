```bash
pvcreate /dev/sdb
vgcreate vg_app /dev/sdb
lvcreate -L 5G -n lv_data vg_app
mkfs.ext4 /dev/vg_app/lv_data
mount /dev/vg_app/lv_data /srv/app-data
```
