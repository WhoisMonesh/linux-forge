```bash
grep -n 'sonar.internal' /etc/hosts
sed -i 's|10.99.99.45|10.20.30.115|g' /etc/hosts
grep -n 'sonar.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `sonar.internal`. Updating only the IP preserves all other host mappings.
