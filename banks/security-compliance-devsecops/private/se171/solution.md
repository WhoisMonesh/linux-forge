```bash
grep -n 'LEGACY_DRIFT_SE171' /etc/falco/rules.d/ha.yaml
sed -i 's|LEGACY_DRIFT_SE171|Detect ha Shell|g' /etc/falco/rules.d/ha.yaml
cat /etc/falco/rules.d/ha.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/ha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
