```bash
grep -n 'LEGACY_DRIFT_CI187' /opt/gitops/flux/theta.yaml
sed -i 's|LEGACY_DRIFT_CI187|name: theta|g' /opt/gitops/flux/theta.yaml
cat /opt/gitops/flux/theta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/theta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
