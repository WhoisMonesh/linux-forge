```bash
sed -i 's|ip_forward=0|net.ipv4.ip_forward=1|g' /etc/sysctl.d/fix-phoenix.conf
```
