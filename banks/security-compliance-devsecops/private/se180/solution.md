```bash
grep -n 'LEGACY_DRIFT_SE180' /etc/falco/rules.d/key.yaml
sed -i 's|LEGACY_DRIFT_SE180|Detect key Shell|g' /etc/falco/rules.d/key.yaml
cat /etc/falco/rules.d/key.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/key.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE180`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
