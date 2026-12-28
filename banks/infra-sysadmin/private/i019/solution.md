```bash
pvcreate /dev/sdb
vgcreate vg_tls /dev/sdb
lvcreate -L 2G -n lv_vault vg_tls
mkfs.ext4 /dev/vg_tls/lv_vault
mount /dev/vg_tls/lv_vault /srv/pki-vault
```
