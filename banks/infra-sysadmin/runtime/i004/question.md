# Provision LVM `vg_logs/lv_audit` at `/var/log/audit-vol`

Using `/dev/sdb`, create VG **`vg_logs`**, allocate a **`6G`** LV named **`lv_audit`**, format as `ext4`, and mount at **`/var/log/audit-vol`**.
