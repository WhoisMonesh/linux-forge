```bash
grep -n 'LEGACY_DRIFT_SR016' /opt/chaos/pod/calc.yaml
sed -i 's|LEGACY_DRIFT_SR016|name: kill-calc|g' /opt/chaos/pod/calc.yaml
cat /opt/chaos/pod/calc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/calc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
