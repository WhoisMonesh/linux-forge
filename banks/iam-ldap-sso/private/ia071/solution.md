```bash
grep -n 'LEGACY_DRIFT_IA071' /etc/krb5.conf.d/bak.conf
sed -i 's|LEGACY_DRIFT_IA071|BAK.INTERNAL|g' /etc/krb5.conf.d/bak.conf
cat /etc/krb5.conf.d/bak.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/bak.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
