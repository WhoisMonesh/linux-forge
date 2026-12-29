```bash
grep -n 'deprecated_ci_target' /opt/gitops/trivy/granite.yaml
sed -i 's|deprecated_ci_target|scan target: granite|g' /opt/gitops/trivy/granite.yaml
cat /opt/gitops/trivy/granite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/granite.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
