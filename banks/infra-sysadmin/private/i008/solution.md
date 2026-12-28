```bash
pvcreate /dev/sdb
vgcreate vg_elk /dev/sdb
lvcreate -L 14G -n lv_indices vg_elk
mkfs.ext4 /dev/vg_elk/lv_indices
mount /dev/vg_elk/lv_indices /var/lib/elastic
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_elk/lv_indices (14G) at /var/lib/elastic` was missing. Creating/mounting the target volume satisfies the storage specification.
