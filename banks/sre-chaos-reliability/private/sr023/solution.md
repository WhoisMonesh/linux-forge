```bash
grep -n 'LEGACY_DRIFT_SR023' /opt/chaos/pod/cms.yaml
sed -i 's|LEGACY_DRIFT_SR023|name: kill-cms|g' /opt/chaos/pod/cms.yaml
cat /opt/chaos/pod/cms.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/cms.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
