```bash
grep -n 'LEGACY_DRIFT_SR047' /opt/chaos/pod/ha.yaml
sed -i 's|LEGACY_DRIFT_SR047|name: kill-ha|g' /opt/chaos/pod/ha.yaml
cat /opt/chaos/pod/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/ha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
