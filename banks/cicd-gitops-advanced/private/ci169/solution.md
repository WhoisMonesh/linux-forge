```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/mesh.yaml
sed -i 's|legacy_runner_stage|name: mesh|g' /opt/gitops/argocd/mesh.yaml
cat /opt/gitops/argocd/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/mesh.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
