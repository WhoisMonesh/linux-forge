```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/epsilon.yaml
sed -i 's|deprecated_ci_target|name: epsilon|g' /opt/gitops/argocd/epsilon.yaml
cat /opt/gitops/argocd/epsilon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/epsilon.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
