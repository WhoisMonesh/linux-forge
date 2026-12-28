```bash
grep -n 'LEGACY_DRIFT_SR005' /opt/chaos/pod/app.yaml
sed -i 's|LEGACY_DRIFT_SR005|name: kill-app|g' /opt/chaos/pod/app.yaml
cat /opt/chaos/pod/app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/app.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
