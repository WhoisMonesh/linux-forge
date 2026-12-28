# Provision LVM `vg_pgdata/lv_tables` at `/var/lib/pg-tables`

Using `/dev/sdb`, create VG **`vg_pgdata`**, allocate a **`12G`** LV named **`lv_tables`**, format as `ext4`, and mount at **`/var/lib/pg-tables`**.
