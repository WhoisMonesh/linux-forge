```bash
grep -n 'LEGACY_DRIFT_ED179' /etc/squid/conf.d/job.conf
sed -i 's|LEGACY_DRIFT_ED179|allow_job|g' /etc/squid/conf.d/job.conf
cat /etc/squid/conf.d/job.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/job.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
