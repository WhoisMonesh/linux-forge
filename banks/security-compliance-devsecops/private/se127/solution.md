```bash
grep -n 'LEGACY_DRIFT_SE127' /etc/falco/rules.d/alert.yaml
sed -i 's|LEGACY_DRIFT_SE127|Detect alert Shell|g' /etc/falco/rules.d/alert.yaml
cat /etc/falco/rules.d/alert.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/alert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
