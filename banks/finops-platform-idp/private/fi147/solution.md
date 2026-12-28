```bash
grep -n 'LEGACY_DRIFT_FI147' /opt/idp/keda/cms.yaml
sed -i 's|LEGACY_DRIFT_FI147|name: cms-scale|g' /opt/idp/keda/cms.yaml
cat /opt/idp/keda/cms.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/cms.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
