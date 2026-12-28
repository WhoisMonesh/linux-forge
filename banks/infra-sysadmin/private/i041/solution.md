```bash
grep -n 'jenkins.internal' /etc/hosts
sed -i 's|10.99.99.41|10.20.30.111|g' /etc/hosts
grep -n 'jenkins.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `jenkins.internal`. Updating only the IP preserves all other host mappings.
