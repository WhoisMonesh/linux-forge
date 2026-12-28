```bash
grep -n 'LEGACY_DRIFT_SE155' /etc/falco/rules.d/edge.yaml
sed -i 's|LEGACY_DRIFT_SE155|Detect edge Shell|g' /etc/falco/rules.d/edge.yaml
cat /etc/falco/rules.d/edge.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
