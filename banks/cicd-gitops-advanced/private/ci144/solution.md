```bash
grep -n 'legacy_runner_stage' /opt/gitops/argocd/ember.yaml
sed -i 's|legacy_runner_stage|name: ember|g' /opt/gitops/argocd/ember.yaml
cat /opt/gitops/argocd/ember.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/ember.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
