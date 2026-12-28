```bash
grep -n 'LEGACY_DRIFT_SE163' /etc/falco/rules.d/flow.yaml
sed -i 's|LEGACY_DRIFT_SE163|Detect flow Shell|g' /etc/falco/rules.d/flow.yaml
cat /etc/falco/rules.d/flow.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/flow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
