```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/mercury.yaml
sed -i 's|legacy_runner_stage|name: mercury|g' /opt/gitops/argocd/mercury.yaml
cat /opt/gitops/argocd/mercury.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/mercury.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
