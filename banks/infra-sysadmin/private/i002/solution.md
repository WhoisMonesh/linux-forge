```bash
pvcreate /dev/sdb
vgcreate vg_pg /dev/sdb
lvcreate -L 8G -n lv_wal vg_pg
mkfs.ext4 /dev/vg_pg/lv_wal
mount /dev/vg_pg/lv_wal /var/lib/pg-wal
```
