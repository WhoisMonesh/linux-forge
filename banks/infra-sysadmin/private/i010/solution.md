```bash
pvcreate /dev/sdb
vgcreate vg_minio /dev/sdb
lvcreate -L 16G -n lv_bucket vg_minio
mkfs.ext4 /dev/vg_minio/lv_bucket
mount /dev/vg_minio/lv_bucket /srv/minio-data
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_minio/lv_bucket (16G) at /srv/minio-data` was missing. Creating/mounting the target volume satisfies the storage specification.
