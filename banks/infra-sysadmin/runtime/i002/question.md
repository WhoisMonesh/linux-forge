# Provision LVM `vg_pg/lv_wal` at `/var/lib/pg-wal`

Using `/dev/sdb`, create VG **`vg_pg`**, allocate a **`8G`** LV named **`lv_wal`**, format as `ext4`, and mount at **`/var/lib/pg-wal`**.
