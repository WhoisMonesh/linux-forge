```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/atlas.yaml
sed -i 's|legacy_runner_stage|name: atlas|g' /opt/gitops/argocd/atlas.yaml
cat /opt/gitops/argocd/atlas.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/atlas.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
