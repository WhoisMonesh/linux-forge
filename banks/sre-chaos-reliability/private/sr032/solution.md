```bash
grep -n 'LEGACY_DRIFT_SR032' /opt/chaos/pod/etl.yaml
sed -i 's|LEGACY_DRIFT_SR032|name: kill-etl|g' /opt/chaos/pod/etl.yaml
cat /opt/chaos/pod/etl.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/etl.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
