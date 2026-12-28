```bash
grep -n 'LEGACY_DRIFT_IA114' /etc/krb5.conf.d/img.conf
sed -i 's|LEGACY_DRIFT_IA114|IMG.INTERNAL|g' /etc/krb5.conf.d/img.conf
cat /etc/krb5.conf.d/img.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/img.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA114`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
