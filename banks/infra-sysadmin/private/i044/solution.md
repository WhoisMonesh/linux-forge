```bash
grep -n 'nexus.internal' /etc/hosts
sed -i 's|10.99.99.44|10.20.30.114|g' /etc/hosts
grep -n 'nexus.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `nexus.internal`. Updating only the IP preserves all other host mappings.
