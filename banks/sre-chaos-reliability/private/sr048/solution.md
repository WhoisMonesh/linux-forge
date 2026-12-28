```bash
grep -n 'LEGACY_DRIFT_SR048' /opt/chaos/pod/hook.yaml
sed -i 's|LEGACY_DRIFT_SR048|name: kill-hook|g' /opt/chaos/pod/hook.yaml
cat /opt/chaos/pod/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
