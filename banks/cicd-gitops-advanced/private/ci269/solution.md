```bash
grep -n 'deprecated_ci_target' /opt/gitops/trivy/frost.yaml
sed -i 's|deprecated_ci_target|scan target: frost|g' /opt/gitops/trivy/frost.yaml
cat /opt/gitops/trivy/frost.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/frost.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
