```bash
pvcreate /dev/sdb
vgcreate vg_bkp /dev/sdb
lvcreate -L 15G -n lv_snaps vg_bkp
mkfs.ext4 /dev/vg_bkp/lv_snaps
mount /dev/vg_bkp/lv_snaps /mnt/snapshots
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_bkp/lv_snaps (15G) at /mnt/snapshots` was missing. Creating/mounting the target volume satisfies the storage specification.
