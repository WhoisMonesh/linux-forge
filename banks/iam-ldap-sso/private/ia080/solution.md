```bash
grep -n 'LEGACY_DRIFT_IA080' /etc/krb5.conf.d/cdn.conf
sed -i 's|LEGACY_DRIFT_IA080|CDN.INTERNAL|g' /etc/krb5.conf.d/cdn.conf
cat /etc/krb5.conf.d/cdn.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/cdn.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
