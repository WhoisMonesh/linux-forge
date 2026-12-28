```bash
grep -n 'LEGACY_DRIFT_SE134' /etc/falco/rules.d/batch.yaml
sed -i 's|LEGACY_DRIFT_SE134|Detect batch Shell|g' /etc/falco/rules.d/batch.yaml
cat /etc/falco/rules.d/batch.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
