```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/gamma.yaml
sed -i 's|deprecated_ci_target|name: gamma|g' /opt/gitops/argocd/gamma.yaml
cat /opt/gitops/argocd/gamma.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/gamma.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
