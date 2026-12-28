```bash
grep -n 'LEGACY_DRIFT_SE148' /etc/falco/rules.d/core.yaml
sed -i 's|LEGACY_DRIFT_SE148|Detect core Shell|g' /etc/falco/rules.d/core.yaml
cat /etc/falco/rules.d/core.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/core.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE148`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
