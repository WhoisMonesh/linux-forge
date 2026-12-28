```bash
grep -n 'LEGACY_DRIFT_ED117' /etc/dovecot/conf.d/90-job.conf
sed -i 's|LEGACY_DRIFT_ED117|namespace job|g' /etc/dovecot/conf.d/90-job.conf
cat /etc/dovecot/conf.d/90-job.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-job.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
