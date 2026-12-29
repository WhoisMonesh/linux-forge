```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/beacon.yaml
sed -i 's|deprecated_ci_target|name: beacon|g' /opt/gitops/argocd/beacon.yaml
cat /opt/gitops/argocd/beacon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/beacon.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
