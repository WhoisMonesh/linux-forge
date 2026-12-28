```bash
grep -n 'LEGACY_DRIFT_SE164' /etc/falco/rules.d/form.yaml
sed -i 's|LEGACY_DRIFT_SE164|Detect form Shell|g' /etc/falco/rules.d/form.yaml
cat /etc/falco/rules.d/form.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
