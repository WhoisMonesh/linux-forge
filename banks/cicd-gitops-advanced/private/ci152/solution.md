```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/granite.yaml
sed -i 's|deprecated_ci_target|name: granite|g' /opt/gitops/argocd/granite.yaml
cat /opt/gitops/argocd/granite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/granite.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
