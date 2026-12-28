```bash
pvcreate /dev/sdb
vgcreate vg_rabbit /dev/sdb
lvcreate -L 6G -n lv_mnesia vg_rabbit
mkfs.ext4 /dev/vg_rabbit/lv_mnesia
mount /dev/vg_rabbit/lv_mnesia /var/lib/rabbit
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_rabbit/lv_mnesia (6G) at /var/lib/rabbit` was missing. Creating/mounting the target volume satisfies the storage specification.
