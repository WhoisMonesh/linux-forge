```bash
grep -n 'LEGACY_DRIFT_SR035' /opt/chaos/pod/fed.yaml
sed -i 's|LEGACY_DRIFT_SR035|name: kill-fed|g' /opt/chaos/pod/fed.yaml
cat /opt/chaos/pod/fed.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/fed.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
