# Provision LVM `vg_ci/lv_cache` at `/var/cache/ci`

Using `/dev/sdb`, create VG **`vg_ci`**, allocate a **`8G`** LV named **`lv_cache`**, format as `ext4`, and mount at **`/var/cache/ci`**.
