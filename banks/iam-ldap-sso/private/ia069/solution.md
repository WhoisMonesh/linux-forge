```bash
grep -n 'LEGACY_DRIFT_IA069' /etc/krb5.conf.d/auth.conf
sed -i 's|LEGACY_DRIFT_IA069|AUTH.INTERNAL|g' /etc/krb5.conf.d/auth.conf
cat /etc/krb5.conf.d/auth.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/auth.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
