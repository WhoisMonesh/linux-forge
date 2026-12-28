```bash
grep -n 'LEGACY_DRIFT_CI211' /opt/gitops/flux/glide.yaml
sed -i 's|LEGACY_DRIFT_CI211|name: glide|g' /opt/gitops/flux/glide.yaml
cat /opt/gitops/flux/glide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/glide.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
