```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/cipher.yaml
sed -i 's|deprecated_ci_target|name: cipher|g' /opt/gitops/argocd/cipher.yaml
cat /opt/gitops/argocd/cipher.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/cipher.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
