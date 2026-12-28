```bash
grep -n 'kafka2.internal' /etc/hosts
sed -i 's|10.99.99.47|10.20.30.117|g' /etc/hosts
grep -n 'kafka2.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `kafka2.internal`. Updating only the IP preserves all other host mappings.
