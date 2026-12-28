# Provision LVM `vg_docker/lv_overlay` at `/var/lib/docker-vol`

Using `/dev/sdb`, create VG **`vg_docker`**, allocate a **`15G`** LV named **`lv_overlay`**, format as `ext4`, and mount at **`/var/lib/docker-vol`**.
