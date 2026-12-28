```bash
pvcreate /dev/sdb
vgcreate vg_pgdata /dev/sdb
lvcreate -L 12G -n lv_tables vg_pgdata
mkfs.ext4 /dev/vg_pgdata/lv_tables
mount /dev/vg_pgdata/lv_tables /var/lib/pg-tables
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_pgdata/lv_tables (12G) at /var/lib/pg-tables` was missing. Creating/mounting the target volume satisfies the storage specification.
