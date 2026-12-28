```bash
grep -n 'LEGACY_DRIFT_SR013' /opt/chaos/pod/boot.yaml
sed -i 's|LEGACY_DRIFT_SR013|name: kill-boot|g' /opt/chaos/pod/boot.yaml
cat /opt/chaos/pod/boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/boot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR013`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
