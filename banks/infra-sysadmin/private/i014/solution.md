```bash
pvcreate /dev/sdb
vgcreate vg_docker /dev/sdb
lvcreate -L 15G -n lv_overlay vg_docker
mkfs.ext4 /dev/vg_docker/lv_overlay
mount /dev/vg_docker/lv_overlay /var/lib/docker-vol
```
