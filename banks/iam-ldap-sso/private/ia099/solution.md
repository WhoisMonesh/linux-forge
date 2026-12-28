```bash
grep -n 'LEGACY_DRIFT_IA099' /etc/krb5.conf.d/fin.conf
sed -i 's|LEGACY_DRIFT_IA099|FIN.INTERNAL|g' /etc/krb5.conf.d/fin.conf
cat /etc/krb5.conf.d/fin.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/fin.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
