```bash
grep -n 'LEGACY_DRIFT_AP234' /etc/apache2/conf-available/rewrite-members.conf
sed -i 's|LEGACY_DRIFT_AP234|https://members.corp.internal/|g' /etc/apache2/conf-available/rewrite-members.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-members.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
