```bash
grep -n 'LEGACY_DRIFT_IA095' /etc/krb5.conf.d/evt.conf
sed -i 's|LEGACY_DRIFT_IA095|EVT.INTERNAL|g' /etc/krb5.conf.d/evt.conf
cat /etc/krb5.conf.d/evt.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/evt.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
