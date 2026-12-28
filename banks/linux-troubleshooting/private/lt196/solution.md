```bash
grep -n 'ip_forward=0' /etc/sysctl.d/fix-batch.conf
sed -i 's|ip_forward=0|ip_forward=1|g' /etc/sysctl.d/fix-batch.conf
cat /etc/sysctl.d/fix-batch.conf
```

**Root cause & fix:** Replacing `ip_forward=0` with `ip_forward=1` restores valid configuration (`net.ipv4.ip_forward=1`) without duplicating keys or corrupting the file.
