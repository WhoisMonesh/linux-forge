```bash
grep -n 'LEGACY_DRIFT_SR039' /opt/chaos/pod/flow.yaml
sed -i 's|LEGACY_DRIFT_SR039|name: kill-flow|g' /opt/chaos/pod/flow.yaml
cat /opt/chaos/pod/flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/flow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
