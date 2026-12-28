```bash
pvcreate /dev/sdb
vgcreate vg_prom /dev/sdb
lvcreate -L 10G -n lv_tsdb vg_prom
mkfs.ext4 /dev/vg_prom/lv_tsdb
mount /dev/vg_prom/lv_tsdb /var/lib/prom-tsdb
```
