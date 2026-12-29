```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/matrix.yaml
sed -i 's|deprecated_ci_target|name: matrix|g' /opt/gitops/argocd/matrix.yaml
cat /opt/gitops/argocd/matrix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/matrix.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
