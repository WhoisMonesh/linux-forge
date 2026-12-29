```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/oxide.yaml
sed -i 's|deprecated_ci_target|name: oxide|g' /opt/gitops/argocd/oxide.yaml
cat /opt/gitops/argocd/oxide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/oxide.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
