```bash
grep -n 'LEGACY_DRIFT_SR006' /opt/chaos/pod/arch.yaml
sed -i 's|LEGACY_DRIFT_SR006|name: kill-arch|g' /opt/chaos/pod/arch.yaml
cat /opt/chaos/pod/arch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/arch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
