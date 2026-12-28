```bash
grep -n 'traefik.internal' /etc/hosts
sed -i 's|10.99.99.59|10.20.30.129|g' /etc/hosts
grep -n 'traefik.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `traefik.internal`. Updating only the IP preserves all other host mappings.
