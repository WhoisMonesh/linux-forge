```bash
pvcreate /dev/sdb
vgcreate vg_ml /dev/sdb
lvcreate -L 14G -n lv_models vg_ml
mkfs.ext4 /dev/vg_ml/lv_models
mount /dev/vg_ml/lv_models /srv/models
```
