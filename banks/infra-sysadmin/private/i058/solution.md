```bash
grep -n 'kong.internal' /etc/hosts
sed -i 's|10.99.99.58|10.20.30.128|g' /etc/hosts
grep -n 'kong.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `kong.internal`. Updating only the IP preserves all other host mappings.
