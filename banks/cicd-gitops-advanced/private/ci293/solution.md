```bash
grep -n 'LEGACY_DRIFT_CI293' /opt/gitops/trivy/node.yaml
sed -i 's|LEGACY_DRIFT_CI293|scan target: node|g' /opt/gitops/trivy/node.yaml
cat /opt/gitops/trivy/node.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/node.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
