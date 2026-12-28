```bash
grep -n 'LEGACY_DRIFT_SE177' /etc/falco/rules.d/ing.yaml
sed -i 's|LEGACY_DRIFT_SE177|Detect ing Shell|g' /etc/falco/rules.d/ing.yaml
cat /etc/falco/rules.d/ing.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/ing.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE177`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
