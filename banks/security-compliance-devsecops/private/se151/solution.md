```bash
grep -n 'LEGACY_DRIFT_SE151' /etc/falco/rules.d/data.yaml
sed -i 's|LEGACY_DRIFT_SE151|Detect data Shell|g' /etc/falco/rules.d/data.yaml
cat /etc/falco/rules.d/data.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/data.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
