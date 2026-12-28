```bash
grep -n 'LEGACY_DRIFT_AP225' /etc/apache2/conf-available/rewrite-jobs.conf
sed -i 's|LEGACY_DRIFT_AP225|https://jobs.corp.internal/|g' /etc/apache2/conf-available/rewrite-jobs.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-jobs.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP225`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
