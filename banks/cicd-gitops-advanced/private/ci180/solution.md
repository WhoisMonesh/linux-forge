```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/peak.yaml
sed -i 's|deprecated_ci_target|name: peak|g' /opt/gitops/argocd/peak.yaml
cat /opt/gitops/argocd/peak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/peak.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
