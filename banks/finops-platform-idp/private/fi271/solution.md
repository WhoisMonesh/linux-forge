```bash
grep -n 'LEGACY_DRIFT_FI271' /opt/idp/finops/cms.yaml
sed -i 's|LEGACY_DRIFT_FI271|team: cms|g' /opt/idp/finops/cms.yaml
cat /opt/idp/finops/cms.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cms.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI271`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
