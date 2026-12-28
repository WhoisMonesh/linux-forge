```bash
grep -n 'LEGACY_DRIFT_SE160' /etc/falco/rules.d/file.yaml
sed -i 's|LEGACY_DRIFT_SE160|Detect file Shell|g' /etc/falco/rules.d/file.yaml
cat /etc/falco/rules.d/file.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/file.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
