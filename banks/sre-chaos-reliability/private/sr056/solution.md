```bash
grep -n 'LEGACY_DRIFT_SR056' /opt/chaos/pod/key.yaml
sed -i 's|LEGACY_DRIFT_SR056|name: kill-key|g' /opt/chaos/pod/key.yaml
cat /opt/chaos/pod/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/key.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
