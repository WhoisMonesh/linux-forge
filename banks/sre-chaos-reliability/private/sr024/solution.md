```bash
grep -n 'LEGACY_DRIFT_SR024' /opt/chaos/pod/core.yaml
sed -i 's|LEGACY_DRIFT_SR024|name: kill-core|g' /opt/chaos/pod/core.yaml
cat /opt/chaos/pod/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/core.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
