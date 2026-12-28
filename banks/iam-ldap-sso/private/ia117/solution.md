```bash
grep -n 'LEGACY_DRIFT_IA117' /etc/krb5.conf.d/job.conf
sed -i 's|LEGACY_DRIFT_IA117|JOB.INTERNAL|g' /etc/krb5.conf.d/job.conf
cat /etc/krb5.conf.d/job.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/job.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
