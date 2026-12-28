```bash
grep -n 'LEGACY_DRIFT_SE161' /etc/falco/rules.d/fin.yaml
sed -i 's|LEGACY_DRIFT_SE161|Detect fin Shell|g' /etc/falco/rules.d/fin.yaml
cat /etc/falco/rules.d/fin.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/fin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
