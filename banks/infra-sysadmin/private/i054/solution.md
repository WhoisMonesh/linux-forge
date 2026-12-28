```bash
grep -n 'elastic.internal' /etc/hosts
sed -i 's|10.99.99.54|10.20.30.124|g' /etc/hosts
grep -n 'elastic.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `elastic.internal`. Updating only the IP preserves all other host mappings.
