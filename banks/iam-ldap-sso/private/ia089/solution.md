```bash
grep -n 'LEGACY_DRIFT_IA089' /etc/krb5.conf.d/data.conf
sed -i 's|LEGACY_DRIFT_IA089|DATA.INTERNAL|g' /etc/krb5.conf.d/data.conf
cat /etc/krb5.conf.d/data.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/data.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
