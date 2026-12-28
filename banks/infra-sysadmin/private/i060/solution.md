```bash
grep -n 'bastion.internal' /etc/hosts
sed -i 's|10.99.99.60|10.20.30.130|g' /etc/hosts
grep -n 'bastion.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `bastion.internal`. Updating only the IP preserves all other host mappings.
