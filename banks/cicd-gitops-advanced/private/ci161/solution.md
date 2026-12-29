```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/lantern.yaml
sed -i 's|deprecated_ci_target|name: lantern|g' /opt/gitops/argocd/lantern.yaml
cat /opt/gitops/argocd/lantern.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/lantern.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
