```bash
pvcreate /dev/sdb
vgcreate vg_etl /dev/sdb
lvcreate -L 10G -n lv_stage vg_etl
mkfs.ext4 /dev/vg_etl/lv_stage
mount /dev/vg_etl/lv_stage /srv/etl-stage
```
