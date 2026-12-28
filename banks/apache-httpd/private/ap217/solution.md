```bash
grep -n 'LEGACY_DRIFT_AP217' /etc/apache2/conf-available/rewrite-grpc.conf
sed -i 's|LEGACY_DRIFT_AP217|https://grpc.corp.internal/|g' /etc/apache2/conf-available/rewrite-grpc.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/rewrite-grpc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
