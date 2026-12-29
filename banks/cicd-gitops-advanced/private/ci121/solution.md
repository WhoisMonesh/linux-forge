```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/alpha.yaml
sed -i 's|deprecated_ci_target|name: alpha|g' /opt/gitops/argocd/alpha.yaml
cat /opt/gitops/argocd/alpha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/alpha.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
