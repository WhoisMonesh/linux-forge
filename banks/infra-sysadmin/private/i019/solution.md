```bash
pvcreate /dev/sdb
vgcreate vg_tls /dev/sdb
lvcreate -L 2G -n lv_vault vg_tls
mkfs.ext4 /dev/vg_tls/lv_vault
mount /dev/vg_tls/lv_vault /srv/pki-vault
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_tls/lv_vault (2G) at /srv/pki-vault` was missing. Creating/mounting the target volume satisfies the storage specification.
