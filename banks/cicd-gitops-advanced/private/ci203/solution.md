```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/edge.yaml
sed -i 's|legacy_runner_stage|name: edge|g' /opt/gitops/flux/edge.yaml
cat /opt/gitops/flux/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/edge.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
