```bash
grep -n 'LEGACY_DRIFT_SE140' /etc/falco/rules.d/calc.yaml
sed -i 's|LEGACY_DRIFT_SE140|Detect calc Shell|g' /etc/falco/rules.d/calc.yaml
cat /etc/falco/rules.d/calc.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/calc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
