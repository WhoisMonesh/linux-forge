```bash
grep -n 'LEGACY_DRIFT_CI182' /opt/gitops/flux/beta.yaml
sed -i 's|LEGACY_DRIFT_CI182|name: beta|g' /opt/gitops/flux/beta.yaml
cat /opt/gitops/flux/beta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/beta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
