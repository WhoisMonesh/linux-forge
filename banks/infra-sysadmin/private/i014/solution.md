```bash
pvcreate /dev/sdb
vgcreate vg_docker /dev/sdb
lvcreate -L 15G -n lv_overlay vg_docker
mkfs.ext4 /dev/vg_docker/lv_overlay
mount /dev/vg_docker/lv_overlay /var/lib/docker-vol
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_docker/lv_overlay (15G) at /var/lib/docker-vol` was missing. Creating/mounting the target volume satisfies the storage specification.
