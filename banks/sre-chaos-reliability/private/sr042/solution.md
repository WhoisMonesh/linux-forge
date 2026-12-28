```bash
grep -n 'LEGACY_DRIFT_SR042' /opt/chaos/pod/geo.yaml
sed -i 's|LEGACY_DRIFT_SR042|name: kill-geo|g' /opt/chaos/pod/geo.yaml
cat /opt/chaos/pod/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/geo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
