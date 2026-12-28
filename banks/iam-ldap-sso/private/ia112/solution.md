```bash
grep -n 'LEGACY_DRIFT_IA112' /etc/krb5.conf.d/iam.conf
sed -i 's|LEGACY_DRIFT_IA112|IAM.INTERNAL|g' /etc/krb5.conf.d/iam.conf
cat /etc/krb5.conf.d/iam.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/iam.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA112`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
