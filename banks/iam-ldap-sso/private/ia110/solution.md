```bash
grep -n 'LEGACY_DRIFT_IA110' /etc/krb5.conf.d/hook.conf
sed -i 's|LEGACY_DRIFT_IA110|HOOK.INTERNAL|g' /etc/krb5.conf.d/hook.conf
cat /etc/krb5.conf.d/hook.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/hook.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
