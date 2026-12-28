```bash
pvcreate /dev/sdb
vgcreate vg_kafka /dev/sdb
lvcreate -L 12G -n lv_topics vg_kafka
mkfs.ext4 /dev/vg_kafka/lv_topics
mount /dev/vg_kafka/lv_topics /var/lib/kafka
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_kafka/lv_topics (12G) at /var/lib/kafka` was missing. Creating/mounting the target volume satisfies the storage specification.
