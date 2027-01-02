```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/beacon.yaml
sed -i 's|legacy_runner_stage|name: beacon|g' /opt/gitops/argocd/beacon.yaml
cat /opt/gitops/argocd/beacon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/beacon.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
