```bash
grep -n 'LEGACY_DRIFT_IA118' /etc/krb5.conf.d/key.conf
sed -i 's|LEGACY_DRIFT_IA118|KEY.INTERNAL|g' /etc/krb5.conf.d/key.conf
cat /etc/krb5.conf.d/key.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/key.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
