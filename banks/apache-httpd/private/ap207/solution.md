```bash
grep -n 'LEGACY_DRIFT_AP207' /etc/apache2/conf-available/rewrite-feed.conf
sed -i 's|LEGACY_DRIFT_AP207|https://feed.corp.internal/|g' /etc/apache2/conf-available/rewrite-feed.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-feed.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
