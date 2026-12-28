# Provision LVM `vg_rabbit/lv_mnesia` at `/var/lib/rabbit`

Using `/dev/sdb`, create VG **`vg_rabbit`**, allocate a **`6G`** LV named **`lv_mnesia`**, format as `ext4`, and mount at **`/var/lib/rabbit`**.
