```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/core.yaml
sed -i 's|legacy_runner_stage|name: core|g' /opt/gitops/argocd/core.yaml
cat /opt/gitops/argocd/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/core.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
