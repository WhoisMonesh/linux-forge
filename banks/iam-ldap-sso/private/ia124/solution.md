```bash
grep -n 'LEGACY_DRIFT_IA124' /etc/krb5.conf.d/meta.conf
sed -i 's|LEGACY_DRIFT_IA124|META.INTERNAL|g' /etc/krb5.conf.d/meta.conf
cat /etc/krb5.conf.d/meta.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/meta.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
