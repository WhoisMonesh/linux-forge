```bash
grep -n 'kibana.internal' /etc/hosts
sed -i 's|10.99.99.55|10.20.30.125|g' /etc/hosts
grep -n 'kibana.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `kibana.internal`. Updating only the IP preserves all other host mappings.
