```bash
pvcreate /dev/sdb
vgcreate vg_ci /dev/sdb
lvcreate -L 8G -n lv_cache vg_ci
mkfs.ext4 /dev/vg_ci/lv_cache
mount /dev/vg_ci/lv_cache /var/cache/ci
```
