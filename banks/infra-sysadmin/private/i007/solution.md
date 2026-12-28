```bash
pvcreate /dev/sdb
vgcreate vg_bkp /dev/sdb
lvcreate -L 15G -n lv_snaps vg_bkp
mkfs.ext4 /dev/vg_bkp/lv_snaps
mount /dev/vg_bkp/lv_snaps /mnt/snapshots
```
