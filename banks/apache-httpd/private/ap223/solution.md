```bash
grep -n 'LEGACY_DRIFT_AP223' /etc/apache2/conf-available/rewrite-inventory.conf
sed -i 's|LEGACY_DRIFT_AP223|https://inventory.corp.internal/|g' /etc/apache2/conf-available/rewrite-inventory.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-inventory.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
