```bash
grep -n 'argocd.internal' /etc/hosts
sed -i 's|10.99.99.42|10.20.30.112|g' /etc/hosts
grep -n 'argocd.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `argocd.internal`. Updating only the IP preserves all other host mappings.
