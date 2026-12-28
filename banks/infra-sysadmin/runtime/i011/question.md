# Provision LVM `vg_redis/lv_aof` at `/var/lib/redis-aof`

Using `/dev/sdb`, create VG **`vg_redis`**, allocate a **`4G`** LV named **`lv_aof`**, format as `ext4`, and mount at **`/var/lib/redis-aof`**.
