```bash
pvcreate /dev/sdb
vgcreate vg_elk /dev/sdb
lvcreate -L 14G -n lv_indices vg_elk
mkfs.ext4 /dev/vg_elk/lv_indices
mount /dev/vg_elk/lv_indices /var/lib/elastic
```
