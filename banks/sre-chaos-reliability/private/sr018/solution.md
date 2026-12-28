```bash
grep -n 'LEGACY_DRIFT_SR018' /opt/chaos/pod/cdn.yaml
sed -i 's|LEGACY_DRIFT_SR018|name: kill-cdn|g' /opt/chaos/pod/cdn.yaml
cat /opt/chaos/pod/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/cdn.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
