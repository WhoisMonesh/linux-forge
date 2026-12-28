```bash
grep -n 'LEGACY_DRIFT_IA096' /etc/krb5.conf.d/exp.conf
sed -i 's|LEGACY_DRIFT_IA096|EXP.INTERNAL|g' /etc/krb5.conf.d/exp.conf
cat /etc/krb5.conf.d/exp.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/exp.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
