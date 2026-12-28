```bash
grep -n 'LEGACY_DRIFT_SE152' /etc/falco/rules.d/db.yaml
sed -i 's|LEGACY_DRIFT_SE152|Detect db Shell|g' /etc/falco/rules.d/db.yaml
cat /etc/falco/rules.d/db.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/db.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
