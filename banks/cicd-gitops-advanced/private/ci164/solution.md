```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/lens.yaml
sed -i 's|legacy_runner_stage|name: lens|g' /opt/gitops/argocd/lens.yaml
cat /opt/gitops/argocd/lens.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/lens.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
