```bash
grep -n 'redis1.internal' /etc/hosts
sed -i 's|10.99.99.51|10.20.30.121|g' /etc/hosts
grep -n 'redis1.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `redis1.internal`. Updating only the IP preserves all other host mappings.
