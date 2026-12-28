```bash
grep -n 'kafka1.internal' /etc/hosts
sed -i 's|10.99.99.46|10.20.30.116|g' /etc/hosts
grep -n 'kafka1.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `kafka1.internal`. Updating only the IP preserves all other host mappings.
