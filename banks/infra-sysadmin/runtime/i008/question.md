# Provision LVM `vg_elk/lv_indices` at `/var/lib/elastic`

Using `/dev/sdb`, create VG **`vg_elk`**, allocate a **`14G`** LV named **`lv_indices`**, format as `ext4`, and mount at **`/var/lib/elastic`**.
