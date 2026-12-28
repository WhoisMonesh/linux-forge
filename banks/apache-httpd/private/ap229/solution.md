```bash
grep -n 'LEGACY_DRIFT_AP229' /etc/apache2/conf-available/rewrite-links.conf
sed -i 's|LEGACY_DRIFT_AP229|https://links.corp.internal/|g' /etc/apache2/conf-available/rewrite-links.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-links.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
