```bash
grep -n 'LEGACY_DRIFT_FI269' /opt/idp/finops/ci.yaml
sed -i 's|LEGACY_DRIFT_FI269|team: ci|g' /opt/idp/finops/ci.yaml
cat /opt/idp/finops/ci.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/ci.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
