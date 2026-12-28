```bash
grep -n 'LEGACY_DRIFT_IA081' /etc/krb5.conf.d/cert.conf
sed -i 's|LEGACY_DRIFT_IA081|CERT.INTERNAL|g' /etc/krb5.conf.d/cert.conf
cat /etc/krb5.conf.d/cert.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/cert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
