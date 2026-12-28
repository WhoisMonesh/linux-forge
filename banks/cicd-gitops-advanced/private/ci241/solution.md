```bash
grep -n 'LEGACY_DRIFT_CI241' /opt/gitops/trivy/alpha.yaml
sed -i 's|LEGACY_DRIFT_CI241|scan target: alpha|g' /opt/gitops/trivy/alpha.yaml
cat /opt/gitops/trivy/alpha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/alpha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
