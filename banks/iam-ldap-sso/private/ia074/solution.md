```bash
grep -n 'LEGACY_DRIFT_IA074' /etc/krb5.conf.d/blob.conf
sed -i 's|LEGACY_DRIFT_IA074|BLOB.INTERNAL|g' /etc/krb5.conf.d/blob.conf
cat /etc/krb5.conf.d/blob.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/blob.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
