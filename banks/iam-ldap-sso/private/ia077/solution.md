```bash
grep -n 'LEGACY_DRIFT_IA077' /etc/krb5.conf.d/cache.conf
sed -i 's|LEGACY_DRIFT_IA077|CACHE.INTERNAL|g' /etc/krb5.conf.d/cache.conf
cat /etc/krb5.conf.d/cache.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/cache.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
