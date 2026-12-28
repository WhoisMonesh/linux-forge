```bash
pvcreate /dev/sdb
vgcreate vg_redis /dev/sdb
lvcreate -L 4G -n lv_aof vg_redis
mkfs.ext4 /dev/vg_redis/lv_aof
mount /dev/vg_redis/lv_aof /var/lib/redis-aof
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_redis/lv_aof (4G) at /var/lib/redis-aof` was missing. Creating/mounting the target volume satisfies the storage specification.
