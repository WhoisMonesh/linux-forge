# Infra Cheat Sheet
- `pvcreate /dev/sdb && vgcreate vg_app /dev/sdb && lvcreate -L 5G -n lv_data vg_app`
- `ufw allow 443/tcp` · `sysctl -w net.ipv4.ip_forward=1`
