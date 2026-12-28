```bash
pvcreate /dev/sdb
vgcreate vg_pg /dev/sdb
lvcreate -L 8G -n lv_wal vg_pg
mkfs.ext4 /dev/vg_pg/lv_wal
mount /dev/vg_pg/lv_wal /var/lib/pg-wal
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_pg/lv_wal (8G) at /var/lib/pg-wal` was missing. Creating/mounting the target volume satisfies the storage specification.
