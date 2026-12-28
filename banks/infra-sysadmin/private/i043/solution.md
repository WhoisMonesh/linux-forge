```bash
grep -n 'harbor.internal' /etc/hosts
sed -i 's|10.99.99.43|10.20.30.113|g' /etc/hosts
grep -n 'harbor.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `harbor.internal`. Updating only the IP preserves all other host mappings.
