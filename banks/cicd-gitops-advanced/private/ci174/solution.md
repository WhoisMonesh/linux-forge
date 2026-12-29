```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/nova.yaml
sed -i 's|deprecated_ci_target|name: nova|g' /opt/gitops/argocd/nova.yaml
cat /opt/gitops/argocd/nova.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/nova.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
