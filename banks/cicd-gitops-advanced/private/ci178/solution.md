```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/origin.yaml
sed -i 's|legacy_runner_stage|name: origin|g' /opt/gitops/argocd/origin.yaml
cat /opt/gitops/argocd/origin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/origin.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
