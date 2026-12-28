```bash
pvcreate /dev/sdb
vgcreate vg_minio /dev/sdb
lvcreate -L 16G -n lv_bucket vg_minio
mkfs.ext4 /dev/vg_minio/lv_bucket
mount /dev/vg_minio/lv_bucket /srv/minio-data
```
