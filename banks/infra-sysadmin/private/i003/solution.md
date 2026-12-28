```bash
pvcreate /dev/sdb
vgcreate vg_pgdata /dev/sdb
lvcreate -L 12G -n lv_tables vg_pgdata
mkfs.ext4 /dev/vg_pgdata/lv_tables
mount /dev/vg_pgdata/lv_tables /var/lib/pg-tables
```
