```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/legacy.yaml
sed -i 's|legacy_runner_stage|name: legacy|g' /opt/gitops/argocd/legacy.yaml
cat /opt/gitops/argocd/legacy.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/legacy.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
