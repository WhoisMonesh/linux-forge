```bash
grep -n 'LEGACY_DRIFT_SE128' /etc/falco/rules.d/api.yaml
sed -i 's|LEGACY_DRIFT_SE128|Detect api Shell|g' /etc/falco/rules.d/api.yaml
cat /etc/falco/rules.d/api.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
