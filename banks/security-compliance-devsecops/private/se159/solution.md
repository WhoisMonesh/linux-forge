```bash
grep -n 'LEGACY_DRIFT_SE159' /etc/falco/rules.d/fed.yaml
sed -i 's|LEGACY_DRIFT_SE159|Detect fed Shell|g' /etc/falco/rules.d/fed.yaml
cat /etc/falco/rules.d/fed.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/fed.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE159`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
