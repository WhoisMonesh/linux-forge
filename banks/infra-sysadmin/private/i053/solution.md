```bash
grep -n 'minio.internal' /etc/hosts
sed -i 's|10.99.99.53|10.20.30.123|g' /etc/hosts
grep -n 'minio.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `minio.internal`. Updating only the IP preserves all other host mappings.
