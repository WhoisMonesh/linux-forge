```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/frost.yaml
sed -i 's|deprecated_ci_target|name: frost|g' /opt/gitops/argocd/frost.yaml
cat /opt/gitops/argocd/frost.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/frost.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
