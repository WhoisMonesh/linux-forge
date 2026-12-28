```bash
grep -n 'nomad.internal' /etc/hosts
sed -i 's|10.99.99.34|10.20.30.104|g' /etc/hosts
grep -n 'nomad.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `nomad.internal`. Updating only the IP preserves all other host mappings.
