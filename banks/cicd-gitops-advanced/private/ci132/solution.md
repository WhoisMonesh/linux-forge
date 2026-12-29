```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/bridge.yaml
sed -i 's|deprecated_ci_target|name: bridge|g' /opt/gitops/argocd/bridge.yaml
cat /opt/gitops/argocd/bridge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/bridge.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
