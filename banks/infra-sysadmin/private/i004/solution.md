```bash
pvcreate /dev/sdb
vgcreate vg_logs /dev/sdb
lvcreate -L 6G -n lv_audit vg_logs
mkfs.ext4 /dev/vg_logs/lv_audit
mount /dev/vg_logs/lv_audit /var/log/audit-vol
```
