```bash
pvcreate /dev/sdb
vgcreate vg_tmp /dev/sdb
lvcreate -L 6G -n lv_scratch vg_tmp
mkfs.ext4 /dev/vg_tmp/lv_scratch
mount /dev/vg_tmp/lv_scratch /mnt/scratch
```
