```bash
grep -n 'jaeger.internal' /etc/hosts
sed -i 's|10.99.99.39|10.20.30.109|g' /etc/hosts
grep -n 'jaeger.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `jaeger.internal`. Updating only the IP preserves all other host mappings.
