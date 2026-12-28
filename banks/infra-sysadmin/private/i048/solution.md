```bash
grep -n 'kafka3.internal' /etc/hosts
sed -i 's|10.99.99.48|10.20.30.118|g' /etc/hosts
grep -n 'kafka3.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `kafka3.internal`. Updating only the IP preserves all other host mappings.
