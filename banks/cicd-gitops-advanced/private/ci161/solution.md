```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/lantern.yaml
sed -i 's|legacy_runner_stage|name: lantern|g' /opt/gitops/argocd/lantern.yaml
cat /opt/gitops/argocd/lantern.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/lantern.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
