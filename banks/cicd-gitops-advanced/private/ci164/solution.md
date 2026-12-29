```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/lens.yaml
sed -i 's|deprecated_ci_target|name: lens|g' /opt/gitops/argocd/lens.yaml
cat /opt/gitops/argocd/lens.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/lens.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
