```bash
grep -n 'LEGACY_DRIFT_IA063' /etc/krb5.conf.d/acct.conf
sed -i 's|LEGACY_DRIFT_IA063|ACCT.INTERNAL|g' /etc/krb5.conf.d/acct.conf
cat /etc/krb5.conf.d/acct.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/acct.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
