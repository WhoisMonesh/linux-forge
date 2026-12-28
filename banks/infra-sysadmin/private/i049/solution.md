```bash
grep -n 'pg-primary.internal' /etc/hosts
sed -i 's|10.99.99.49|10.20.30.119|g' /etc/hosts
grep -n 'pg-primary.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `pg-primary.internal`. Updating only the IP preserves all other host mappings.
