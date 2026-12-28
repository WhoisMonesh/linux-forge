```bash
grep -n 'prom.internal' /etc/hosts
sed -i 's|10.99.99.35|10.20.30.105|g' /etc/hosts
grep -n 'prom.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `prom.internal`. Updating only the IP preserves all other host mappings.
