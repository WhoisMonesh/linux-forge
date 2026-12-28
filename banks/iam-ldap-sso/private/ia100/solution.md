```bash
grep -n 'LEGACY_DRIFT_IA100' /etc/krb5.conf.d/flag.conf
sed -i 's|LEGACY_DRIFT_IA100|FLAG.INTERNAL|g' /etc/krb5.conf.d/flag.conf
cat /etc/krb5.conf.d/flag.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/flag.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
