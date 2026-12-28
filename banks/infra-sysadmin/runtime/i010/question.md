# Provision LVM `vg_minio/lv_bucket` at `/srv/minio-data`

Using `/dev/sdb`, create VG **`vg_minio`**, allocate a **`16G`** LV named **`lv_bucket`**, format as `ext4`, and mount at **`/srv/minio-data`**.
