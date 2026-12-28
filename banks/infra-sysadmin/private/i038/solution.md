```bash
grep -n 'tempo.internal' /etc/hosts
sed -i 's|10.99.99.38|10.20.30.108|g' /etc/hosts
grep -n 'tempo.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `tempo.internal`. Updating only the IP preserves all other host mappings.
