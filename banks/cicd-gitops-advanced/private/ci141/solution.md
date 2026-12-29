```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/drift.yaml
sed -i 's|deprecated_ci_target|name: drift|g' /opt/gitops/argocd/drift.yaml
cat /opt/gitops/argocd/drift.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/drift.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
