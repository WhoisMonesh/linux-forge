```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/lunar.yaml
sed -i 's|legacy_runner_stage|name: lunar|g' /opt/gitops/argocd/lunar.yaml
cat /opt/gitops/argocd/lunar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/lunar.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
