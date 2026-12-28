```bash
grep -n 'LEGACY_DRIFT_AP222' /etc/apache2/conf-available/rewrite-ingest.conf
sed -i 's|LEGACY_DRIFT_AP222|https://ingest.corp.internal/|g' /etc/apache2/conf-available/rewrite-ingest.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-ingest.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
