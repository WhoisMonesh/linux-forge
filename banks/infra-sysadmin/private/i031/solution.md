```bash
grep -n 'auth.internal' /etc/hosts
sed -i 's|10.99.99.31|10.20.30.101|g' /etc/hosts
grep -n 'auth.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `auth.internal`. Updating only the IP preserves all other host mappings.
