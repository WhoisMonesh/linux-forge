```bash
grep -n 'LEGACY_DRIFT_FI278' /opt/idp/finops/docs.yaml
sed -i 's|LEGACY_DRIFT_FI278|team: docs|g' /opt/idp/finops/docs.yaml
cat /opt/idp/finops/docs.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/docs.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
