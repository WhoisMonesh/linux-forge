```bash
grep -n 'LEGACY_DRIFT_CI196' /opt/gitops/flux/cloud.yaml
sed -i 's|LEGACY_DRIFT_CI196|name: cloud|g' /opt/gitops/flux/cloud.yaml
cat /opt/gitops/flux/cloud.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/cloud.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
