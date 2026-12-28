```bash
grep -n 'loki.internal' /etc/hosts
sed -i 's|10.99.99.37|10.20.30.107|g' /etc/hosts
grep -n 'loki.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `loki.internal`. Updating only the IP preserves all other host mappings.
