```bash
grep -n 'LEGACY_DRIFT_IA066' /etc/krb5.conf.d/api.conf
sed -i 's|LEGACY_DRIFT_IA066|API.INTERNAL|g' /etc/krb5.conf.d/api.conf
cat /etc/krb5.conf.d/api.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/api.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
