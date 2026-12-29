```bash
grep -n 'deprecated_ci_target' /opt/gitops/trivy/jet.yaml
sed -i 's|deprecated_ci_target|scan target: jet|g' /opt/gitops/trivy/jet.yaml
cat /opt/gitops/trivy/jet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/jet.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
