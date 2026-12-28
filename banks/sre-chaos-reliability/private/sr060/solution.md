```bash
grep -n 'LEGACY_DRIFT_SR060' /opt/chaos/pod/map.yaml
sed -i 's|LEGACY_DRIFT_SR060|name: kill-map|g' /opt/chaos/pod/map.yaml
cat /opt/chaos/pod/map.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/map.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
