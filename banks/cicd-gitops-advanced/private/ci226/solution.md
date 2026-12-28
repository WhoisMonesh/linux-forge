```bash
grep -n 'LEGACY_DRIFT_CI226' /opt/gitops/flux/matrix.yaml
sed -i 's|LEGACY_DRIFT_CI226|name: matrix|g' /opt/gitops/flux/matrix.yaml
cat /opt/gitops/flux/matrix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/matrix.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
