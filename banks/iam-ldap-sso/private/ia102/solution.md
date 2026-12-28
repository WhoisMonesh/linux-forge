```bash
grep -n 'LEGACY_DRIFT_IA102' /etc/krb5.conf.d/form.conf
sed -i 's|LEGACY_DRIFT_IA102|FORM.INTERNAL|g' /etc/krb5.conf.d/form.conf
cat /etc/krb5.conf.d/form.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/form.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
