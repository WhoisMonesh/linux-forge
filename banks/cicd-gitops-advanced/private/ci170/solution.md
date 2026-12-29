```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/meteor.yaml
sed -i 's|deprecated_ci_target|name: meteor|g' /opt/gitops/argocd/meteor.yaml
cat /opt/gitops/argocd/meteor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/meteor.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
