```bash
grep -n 'LEGACY_DRIFT_SE149' /etc/falco/rules.d/crm.yaml
sed -i 's|LEGACY_DRIFT_SE149|Detect crm Shell|g' /etc/falco/rules.d/crm.yaml
cat /etc/falco/rules.d/crm.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
