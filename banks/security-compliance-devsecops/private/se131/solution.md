```bash
grep -n 'LEGACY_DRIFT_SE131' /etc/falco/rules.d/auth.yaml
sed -i 's|LEGACY_DRIFT_SE131|Detect auth Shell|g' /etc/falco/rules.d/auth.yaml
cat /etc/falco/rules.d/auth.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/auth.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
