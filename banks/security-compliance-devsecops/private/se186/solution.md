```bash
grep -n 'LEGACY_DRIFT_SE186' /etc/falco/rules.d/meta.yaml
sed -i 's|LEGACY_DRIFT_SE186|Detect meta Shell|g' /etc/falco/rules.d/meta.yaml
cat /etc/falco/rules.d/meta.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/meta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
