```bash
grep -n 'LEGACY_DRIFT_AP221' /etc/apache2/conf-available/rewrite-images.conf
sed -i 's|LEGACY_DRIFT_AP221|https://images.corp.internal/|g' /etc/apache2/conf-available/rewrite-images.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-images.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
