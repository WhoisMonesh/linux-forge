```bash
pvcreate /dev/sdb
vgcreate vg_art /dev/sdb
lvcreate -L 12G -n lv_builds vg_art
mkfs.ext4 /dev/vg_art/lv_builds
mount /dev/vg_art/lv_builds /srv/artifacts
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_art/lv_builds (12G) at /srv/artifacts` was missing. Creating/mounting the target volume satisfies the storage specification.
