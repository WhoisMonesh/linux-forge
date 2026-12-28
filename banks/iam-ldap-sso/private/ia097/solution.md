```bash
grep -n 'LEGACY_DRIFT_IA097' /etc/krb5.conf.d/fed.conf
sed -i 's|LEGACY_DRIFT_IA097|FED.INTERNAL|g' /etc/krb5.conf.d/fed.conf
cat /etc/krb5.conf.d/fed.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/fed.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
