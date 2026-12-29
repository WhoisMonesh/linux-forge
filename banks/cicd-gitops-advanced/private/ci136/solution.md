```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/cloud.yaml
sed -i 's|deprecated_ci_target|name: cloud|g' /opt/gitops/argocd/cloud.yaml
cat /opt/gitops/argocd/cloud.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/cloud.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
