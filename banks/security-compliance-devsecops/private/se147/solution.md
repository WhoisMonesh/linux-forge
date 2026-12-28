```bash
grep -n 'LEGACY_DRIFT_SE147' /etc/falco/rules.d/cms.yaml
sed -i 's|LEGACY_DRIFT_SE147|Detect cms Shell|g' /etc/falco/rules.d/cms.yaml
cat /etc/falco/rules.d/cms.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/cms.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
