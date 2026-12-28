```bash
grep -n 'LEGACY_DRIFT_SR010' /opt/chaos/pod/batch.yaml
sed -i 's|LEGACY_DRIFT_SR010|name: kill-batch|g' /opt/chaos/pod/batch.yaml
cat /opt/chaos/pod/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
