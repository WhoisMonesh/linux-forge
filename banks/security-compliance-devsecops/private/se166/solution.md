```bash
grep -n 'LEGACY_DRIFT_SE166' /etc/falco/rules.d/geo.yaml
sed -i 's|LEGACY_DRIFT_SE166|Detect geo Shell|g' /etc/falco/rules.d/geo.yaml
cat /etc/falco/rules.d/geo.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/geo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
