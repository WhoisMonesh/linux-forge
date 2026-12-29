```bash
grep -n 'deprecated_ci_target' /opt/gitops/trivy/flare.yaml
sed -i 's|deprecated_ci_target|scan target: flare|g' /opt/gitops/trivy/flare.yaml
cat /opt/gitops/trivy/flare.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/flare.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
