```bash
grep -n 'LEGACY_DRIFT_SE129' /etc/falco/rules.d/app.yaml
sed -i 's|LEGACY_DRIFT_SE129|Detect app Shell|g' /etc/falco/rules.d/app.yaml
cat /etc/falco/rules.d/app.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/app.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
