```bash
grep -n 'LEGACY_DRIFT_IA064' /etc/krb5.conf.d/adm.conf
sed -i 's|LEGACY_DRIFT_IA064|ADM.INTERNAL|g' /etc/krb5.conf.d/adm.conf
cat /etc/krb5.conf.d/adm.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/adm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
