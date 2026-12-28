```bash
grep -n 'LEGACY_DRIFT_ED055' /etc/postfix/maps/job.cf
sed -i 's|LEGACY_DRIFT_ED055|job.corp.internal|g' /etc/postfix/maps/job.cf
cat /etc/postfix/maps/job.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/job.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
