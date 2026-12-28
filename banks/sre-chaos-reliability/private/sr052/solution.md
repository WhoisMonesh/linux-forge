```bash
grep -n 'LEGACY_DRIFT_SR052' /opt/chaos/pod/img.yaml
sed -i 's|LEGACY_DRIFT_SR052|name: kill-img|g' /opt/chaos/pod/img.yaml
cat /opt/chaos/pod/img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/img.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR052`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
