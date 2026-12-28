```bash
grep -n 'LEGACY_DRIFT_FI288' /opt/idp/finops/form.yaml
sed -i 's|LEGACY_DRIFT_FI288|team: form|g' /opt/idp/finops/form.yaml
cat /opt/idp/finops/form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
