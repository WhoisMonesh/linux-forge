```bash
grep -n 'grafana.internal' /etc/hosts
sed -i 's|10.99.99.36|10.20.30.106|g' /etc/hosts
grep -n 'grafana.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `grafana.internal`. Updating only the IP preserves all other host mappings.
