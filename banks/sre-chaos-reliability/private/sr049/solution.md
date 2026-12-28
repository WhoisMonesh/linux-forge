```bash
grep -n 'LEGACY_DRIFT_SR049' /opt/chaos/pod/hr.yaml
sed -i 's|LEGACY_DRIFT_SR049|name: kill-hr|g' /opt/chaos/pod/hr.yaml
cat /opt/chaos/pod/hr.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/hr.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
