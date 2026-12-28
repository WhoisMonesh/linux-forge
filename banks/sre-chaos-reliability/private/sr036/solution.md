```bash
grep -n 'LEGACY_DRIFT_SR036' /opt/chaos/pod/file.yaml
sed -i 's|LEGACY_DRIFT_SR036|name: kill-file|g' /opt/chaos/pod/file.yaml
cat /opt/chaos/pod/file.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/file.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
