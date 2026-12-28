```bash
grep -n 'LEGACY_DRIFT_SE139' /etc/falco/rules.d/cache.yaml
sed -i 's|LEGACY_DRIFT_SE139|Detect cache Shell|g' /etc/falco/rules.d/cache.yaml
cat /etc/falco/rules.d/cache.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/cache.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE139`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
