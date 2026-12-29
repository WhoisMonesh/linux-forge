```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/origin.yaml
sed -i 's|deprecated_ci_target|name: origin|g' /opt/gitops/argocd/origin.yaml
cat /opt/gitops/argocd/origin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/origin.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
