```bash
grep -n 'keycloak.internal' /etc/hosts
sed -i 's|10.99.99.57|10.20.30.127|g' /etc/hosts
grep -n 'keycloak.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `keycloak.internal`. Updating only the IP preserves all other host mappings.
