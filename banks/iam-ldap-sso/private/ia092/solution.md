```bash
grep -n 'LEGACY_DRIFT_IA092' /etc/krb5.conf.d/docs.conf
sed -i 's|LEGACY_DRIFT_IA092|DOCS.INTERNAL|g' /etc/krb5.conf.d/docs.conf
cat /etc/krb5.conf.d/docs.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/docs.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
