```bash
grep -n 'LEGACY_DRIFT_SE126' /etc/falco/rules.d/adm.yaml
sed -i 's|LEGACY_DRIFT_SE126|Detect adm Shell|g' /etc/falco/rules.d/adm.yaml
cat /etc/falco/rules.d/adm.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/adm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE126`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
