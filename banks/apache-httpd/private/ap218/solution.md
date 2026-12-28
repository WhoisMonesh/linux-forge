```bash
grep -n 'LEGACY_DRIFT_AP218' /etc/apache2/conf-available/rewrite-helpdesk.conf
sed -i 's|LEGACY_DRIFT_AP218|https://helpdesk.corp.internal/|g' /etc/apache2/conf-available/rewrite-helpdesk.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-helpdesk.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
