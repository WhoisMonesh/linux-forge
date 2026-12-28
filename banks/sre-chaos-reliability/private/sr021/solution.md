```bash
grep -n 'LEGACY_DRIFT_SR021' /opt/chaos/pod/ci.yaml
sed -i 's|LEGACY_DRIFT_SR021|name: kill-ci|g' /opt/chaos/pod/ci.yaml
cat /opt/chaos/pod/ci.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/ci.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
