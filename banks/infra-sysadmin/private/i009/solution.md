```bash
pvcreate /dev/sdb
vgcreate vg_prom /dev/sdb
lvcreate -L 10G -n lv_tsdb vg_prom
mkfs.ext4 /dev/vg_prom/lv_tsdb
mount /dev/vg_prom/lv_tsdb /var/lib/prom-tsdb
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_prom/lv_tsdb (10G) at /var/lib/prom-tsdb` was missing. Creating/mounting the target volume satisfies the storage specification.
