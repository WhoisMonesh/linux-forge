```bash
grep -n 'LEGACY_DRIFT_CI271' /opt/gitops/trivy/glide.yaml
sed -i 's|LEGACY_DRIFT_CI271|scan target: glide|g' /opt/gitops/trivy/glide.yaml
cat /opt/gitops/trivy/glide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/glide.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI271`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
