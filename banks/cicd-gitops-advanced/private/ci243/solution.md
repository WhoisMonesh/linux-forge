```bash
grep -n 'deprecated_ci_target' /opt/gitops/trivy/gamma.yaml
sed -i 's|deprecated_ci_target|scan target: gamma|g' /opt/gitops/trivy/gamma.yaml
cat /opt/gitops/trivy/gamma.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/gamma.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
