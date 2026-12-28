```bash
pvcreate /dev/sdb
vgcreate vg_tmp /dev/sdb
lvcreate -L 6G -n lv_scratch vg_tmp
mkfs.ext4 /dev/vg_tmp/lv_scratch
mount /dev/vg_tmp/lv_scratch /mnt/scratch
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_tmp/lv_scratch (6G) at /mnt/scratch` was missing. Creating/mounting the target volume satisfies the storage specification.
