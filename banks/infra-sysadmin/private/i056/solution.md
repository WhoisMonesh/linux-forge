```bash
grep -n 'sentry.internal' /etc/hosts
sed -i 's|10.99.99.56|10.20.30.126|g' /etc/hosts
grep -n 'sentry.internal' /etc/hosts
```

**Root cause & fix:** `/etc/hosts` had a stale IP for `sentry.internal`. Updating only the IP preserves all other host mappings.
