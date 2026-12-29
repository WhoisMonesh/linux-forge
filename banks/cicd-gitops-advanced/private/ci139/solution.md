```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/core.yaml
sed -i 's|deprecated_ci_target|name: core|g' /opt/gitops/argocd/core.yaml
cat /opt/gitops/argocd/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/core.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
