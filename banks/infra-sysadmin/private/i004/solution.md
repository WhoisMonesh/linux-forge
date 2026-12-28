```bash
pvcreate /dev/sdb
vgcreate vg_logs /dev/sdb
lvcreate -L 6G -n lv_audit vg_logs
mkfs.ext4 /dev/vg_logs/lv_audit
mount /dev/vg_logs/lv_audit /var/log/audit-vol
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_logs/lv_audit (6G) at /var/log/audit-vol` was missing. Creating/mounting the target volume satisfies the storage specification.
