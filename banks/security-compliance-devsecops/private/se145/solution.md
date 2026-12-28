```bash
grep -n 'LEGACY_DRIFT_SE145' /etc/falco/rules.d/ci.yaml
sed -i 's|LEGACY_DRIFT_SE145|Detect ci Shell|g' /etc/falco/rules.d/ci.yaml
cat /etc/falco/rules.d/ci.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/ci.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE145`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
