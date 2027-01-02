```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/jade.yaml
sed -i 's|legacy_runner_stage|name: jade|g' /opt/gitops/argocd/jade.yaml
cat /opt/gitops/argocd/jade.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/jade.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
