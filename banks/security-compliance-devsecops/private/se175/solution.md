```bash
grep -n 'LEGACY_DRIFT_SE175' /etc/falco/rules.d/idx.yaml
sed -i 's|LEGACY_DRIFT_SE175|Detect idx Shell|g' /etc/falco/rules.d/idx.yaml
cat /etc/falco/rules.d/idx.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/idx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE175`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
