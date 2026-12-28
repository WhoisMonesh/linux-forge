```bash
grep -n 'LEGACY_DRIFT_SE162' /etc/falco/rules.d/flag.yaml
sed -i 's|LEGACY_DRIFT_SE162|Detect flag Shell|g' /etc/falco/rules.d/flag.yaml
cat /etc/falco/rules.d/flag.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
