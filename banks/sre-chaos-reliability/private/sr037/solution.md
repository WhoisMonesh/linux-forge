```bash
grep -n 'LEGACY_DRIFT_SR037' /opt/chaos/pod/fin.yaml
sed -i 's|LEGACY_DRIFT_SR037|name: kill-fin|g' /opt/chaos/pod/fin.yaml
cat /opt/chaos/pod/fin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/fin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
