# Provision LVM `vg_prom/lv_tsdb` at `/var/lib/prom-tsdb`

Using `/dev/sdb`, create VG **`vg_prom`**, allocate a **`10G`** LV named **`lv_tsdb`**, format as `ext4`, and mount at **`/var/lib/prom-tsdb`**.
