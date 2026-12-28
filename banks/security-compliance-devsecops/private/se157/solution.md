```bash
grep -n 'LEGACY_DRIFT_SE157' /etc/falco/rules.d/evt.yaml
sed -i 's|LEGACY_DRIFT_SE157|Detect evt Shell|g' /etc/falco/rules.d/evt.yaml
cat /etc/falco/rules.d/evt.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/evt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
