```bash
sed -i 's|ip_forward=0|ip_forward=1|g' /etc/sysctl.d/fix-cache.conf
cat /etc/sysctl.d/fix-cache.conf
```

**Why:** Replacing `ip_forward=0` with `ip_forward=1` restores valid configuration (`net.ipv4.ip_forward=1`) without duplicating keys or corrupting the file.
