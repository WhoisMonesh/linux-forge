```bash
grep -n 'LEGACY_DRIFT_SR058' /opt/chaos/pod/log.yaml
sed -i 's|LEGACY_DRIFT_SR058|name: kill-log|g' /opt/chaos/pod/log.yaml
cat /opt/chaos/pod/log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/log.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
