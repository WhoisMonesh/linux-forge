```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/node.yaml
sed -i 's|deprecated_ci_target|name: node|g' /opt/gitops/argocd/node.yaml
cat /opt/gitops/argocd/node.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/node.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
