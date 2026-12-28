```bash
grep -n 'LEGACY_DRIFT_IA101' /etc/krb5.conf.d/flow.conf
sed -i 's|LEGACY_DRIFT_IA101|FLOW.INTERNAL|g' /etc/krb5.conf.d/flow.conf
cat /etc/krb5.conf.d/flow.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/flow.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
