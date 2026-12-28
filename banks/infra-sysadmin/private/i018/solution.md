```bash
pvcreate /dev/sdb
vgcreate vg_etl /dev/sdb
lvcreate -L 10G -n lv_stage vg_etl
mkfs.ext4 /dev/vg_etl/lv_stage
mount /dev/vg_etl/lv_stage /srv/etl-stage
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_etl/lv_stage (10G) at /srv/etl-stage` was missing. Creating/mounting the target volume satisfies the storage specification.
