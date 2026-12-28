```bash
grep -n 'LEGACY_DRIFT_IA086' /etc/krb5.conf.d/core.conf
sed -i 's|LEGACY_DRIFT_IA086|CORE.INTERNAL|g' /etc/krb5.conf.d/core.conf
cat /etc/krb5.conf.d/core.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/core.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
