```bash
grep -n 'LEGACY_DRIFT_SR046' /opt/chaos/pod/gw.yaml
sed -i 's|LEGACY_DRIFT_SR046|name: kill-gw|g' /opt/chaos/pod/gw.yaml
cat /opt/chaos/pod/gw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/gw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
