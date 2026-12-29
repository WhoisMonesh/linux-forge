```bash
grep -n 'deprecated_ci_target' /opt/gitops/trivy/jade.yaml
sed -i 's|deprecated_ci_target|scan target: jade|g' /opt/gitops/trivy/jade.yaml
cat /opt/gitops/trivy/jade.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/jade.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
