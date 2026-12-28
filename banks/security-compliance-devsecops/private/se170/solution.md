```bash
grep -n 'LEGACY_DRIFT_SE170' /etc/falco/rules.d/gw.yaml
sed -i 's|LEGACY_DRIFT_SE170|Detect gw Shell|g' /etc/falco/rules.d/gw.yaml
cat /etc/falco/rules.d/gw.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/gw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
