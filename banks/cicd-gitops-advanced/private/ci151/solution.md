```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/glide.yaml
sed -i 's|deprecated_ci_target|name: glide|g' /opt/gitops/argocd/glide.yaml
cat /opt/gitops/argocd/glide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/glide.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
