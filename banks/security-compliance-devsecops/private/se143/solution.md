```bash
grep -n 'LEGACY_DRIFT_SE143' /etc/falco/rules.d/cert.yaml
sed -i 's|LEGACY_DRIFT_SE143|Detect cert Shell|g' /etc/falco/rules.d/cert.yaml
cat /etc/falco/rules.d/cert.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
