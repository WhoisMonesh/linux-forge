```bash
grep -n 'LEGACY_DRIFT_SR004' /opt/chaos/pod/api.yaml
sed -i 's|LEGACY_DRIFT_SR004|name: kill-api|g' /opt/chaos/pod/api.yaml
cat /opt/chaos/pod/api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
