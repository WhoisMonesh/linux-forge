# Provision LVM `vg_kafka/lv_topics` at `/var/lib/kafka`

Using `/dev/sdb`, create VG **`vg_kafka`**, allocate a **`12G`** LV named **`lv_topics`**, format as `ext4`, and mount at **`/var/lib/kafka`**.
