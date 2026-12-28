```bash
grep -n 'redis2.internal' /etc/hosts
sed -i 's|10.99.99.52|10.20.30.122|g' /etc/hosts
grep -n 'redis2.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `redis2.internal`. Updating only the IP preserves all other host mappings.
