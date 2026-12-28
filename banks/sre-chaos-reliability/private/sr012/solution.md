```bash
grep -n 'LEGACY_DRIFT_SR012' /opt/chaos/pod/blob.yaml
sed -i 's|LEGACY_DRIFT_SR012|name: kill-blob|g' /opt/chaos/pod/blob.yaml
cat /opt/chaos/pod/blob.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/blob.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
