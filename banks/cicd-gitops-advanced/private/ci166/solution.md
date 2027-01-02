```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/matrix.yaml
sed -i 's|legacy_runner_stage|name: matrix|g' /opt/gitops/argocd/matrix.yaml
cat /opt/gitops/argocd/matrix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/matrix.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
