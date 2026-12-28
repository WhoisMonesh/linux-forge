```bash
grep -n 'LEGACY_DRIFT_CI243' /opt/gitops/trivy/gamma.yaml
sed -i 's|LEGACY_DRIFT_CI243|scan target: gamma|g' /opt/gitops/trivy/gamma.yaml
cat /opt/gitops/trivy/gamma.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/gamma.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
