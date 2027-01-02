```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/flare.yaml
sed -i 's|legacy_runner_stage|name: flare|g' /opt/gitops/argocd/flare.yaml
cat /opt/gitops/argocd/flare.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/flare.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
