```bash
grep -n 'LEGACY_DRIFT_IA104' /etc/krb5.conf.d/geo.conf
sed -i 's|LEGACY_DRIFT_IA104|GEO.INTERNAL|g' /etc/krb5.conf.d/geo.conf
cat /etc/krb5.conf.d/geo.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/geo.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
