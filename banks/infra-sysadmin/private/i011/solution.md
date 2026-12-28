```bash
pvcreate /dev/sdb
vgcreate vg_redis /dev/sdb
lvcreate -L 4G -n lv_aof vg_redis
mkfs.ext4 /dev/vg_redis/lv_aof
mount /dev/vg_redis/lv_aof /var/lib/redis-aof
```
