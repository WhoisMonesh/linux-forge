```bash
grep -n 'LEGACY_DRIFT_SR009' /opt/chaos/pod/bak.yaml
sed -i 's|LEGACY_DRIFT_SR009|name: kill-bak|g' /opt/chaos/pod/bak.yaml
cat /opt/chaos/pod/bak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/bak.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
