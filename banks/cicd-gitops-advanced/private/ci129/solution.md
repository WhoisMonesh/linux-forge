```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/apex.yaml
sed -i 's|deprecated_ci_target|name: apex|g' /opt/gitops/argocd/apex.yaml
cat /opt/gitops/argocd/apex.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/apex.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
