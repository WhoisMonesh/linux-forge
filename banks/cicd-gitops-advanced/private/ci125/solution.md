```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/epsilon.yaml
sed -i 's|legacy_runner_stage|name: epsilon|g' /opt/gitops/argocd/epsilon.yaml
cat /opt/gitops/argocd/epsilon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/epsilon.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
