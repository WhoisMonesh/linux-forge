```bash
grep -n 'LEGACY_DRIFT_IA113' /etc/krb5.conf.d/idx.conf
sed -i 's|LEGACY_DRIFT_IA113|IDX.INTERNAL|g' /etc/krb5.conf.d/idx.conf
cat /etc/krb5.conf.d/idx.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/idx.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
