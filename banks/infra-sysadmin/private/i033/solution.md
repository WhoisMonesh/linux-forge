```bash
grep -n 'consul.internal' /etc/hosts
sed -i 's|10.99.99.33|10.20.30.103|g' /etc/hosts
grep -n 'consul.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `consul.internal`. Updating only the IP preserves all other host mappings.
