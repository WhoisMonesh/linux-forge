```bash
pvcreate /dev/sdb
vgcreate vg_rabbit /dev/sdb
lvcreate -L 6G -n lv_mnesia vg_rabbit
mkfs.ext4 /dev/vg_rabbit/lv_mnesia
mount /dev/vg_rabbit/lv_mnesia /var/lib/rabbit
```
