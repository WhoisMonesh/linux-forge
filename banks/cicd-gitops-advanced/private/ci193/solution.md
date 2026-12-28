```bash
grep -n 'LEGACY_DRIFT_CI193' /opt/gitops/flux/carbon.yaml
sed -i 's|LEGACY_DRIFT_CI193|name: carbon|g' /opt/gitops/flux/carbon.yaml
cat /opt/gitops/flux/carbon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/carbon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
