```bash
grep -n 'vault.internal' /etc/hosts
sed -i 's|10.99.99.32|10.20.30.102|g' /etc/hosts
grep -n 'vault.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `vault.internal`. Updating only the IP preserves all other host mappings.
