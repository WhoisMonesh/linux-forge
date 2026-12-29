```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/harbor.yaml
sed -i 's|deprecated_ci_target|name: harbor|g' /opt/gitops/argocd/harbor.yaml
cat /opt/gitops/argocd/harbor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/harbor.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
