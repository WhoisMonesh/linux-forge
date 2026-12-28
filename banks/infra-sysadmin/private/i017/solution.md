```bash
pvcreate /dev/sdb
vgcreate vg_ml /dev/sdb
lvcreate -L 14G -n lv_models vg_ml
mkfs.ext4 /dev/vg_ml/lv_models
mount /dev/vg_ml/lv_models /srv/models
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_ml/lv_models (14G) at /srv/models` was missing. Creating/mounting the target volume satisfies the storage specification.
