```bash
grep -n 'pg-replica.internal' /etc/hosts
sed -i 's|10.99.99.50|10.20.30.120|g' /etc/hosts
grep -n 'pg-replica.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `pg-replica.internal`. Updating only the IP preserves all other host mappings.
