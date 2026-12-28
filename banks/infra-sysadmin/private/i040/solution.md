```bash
grep -n 'gitlab.internal' /etc/hosts
sed -i 's|10.99.99.40|10.20.30.110|g' /etc/hosts
grep -n 'gitlab.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `gitlab.internal`. Updating only the IP preserves all other host mappings.
