```bash
grep -n 'LEGACY_DRIFT_SR028' /opt/chaos/pod/db.yaml
sed -i 's|LEGACY_DRIFT_SR028|name: kill-db|g' /opt/chaos/pod/db.yaml
cat /opt/chaos/pod/db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/db.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
