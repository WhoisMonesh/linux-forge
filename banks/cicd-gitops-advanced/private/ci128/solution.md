```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/omega.yaml
sed -i 's|deprecated_ci_target|name: omega|g' /opt/gitops/argocd/omega.yaml
cat /opt/gitops/argocd/omega.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/omega.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
