```bash
grep -n 'LEGACY_DRIFT_SE156' /etc/falco/rules.d/etl.yaml
sed -i 's|LEGACY_DRIFT_SE156|Detect etl Shell|g' /etc/falco/rules.d/etl.yaml
cat /etc/falco/rules.d/etl.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/etl.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
