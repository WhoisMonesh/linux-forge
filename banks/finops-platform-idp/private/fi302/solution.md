```bash
grep -n 'LEGACY_DRIFT_FI302' /opt/idp/finops/inv.yaml
sed -i 's|LEGACY_DRIFT_FI302|team: inv|g' /opt/idp/finops/inv.yaml
cat /opt/idp/finops/inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/inv.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI302`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
