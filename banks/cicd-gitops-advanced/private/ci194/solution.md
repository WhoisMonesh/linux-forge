```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/cedar.yaml
sed -i 's|legacy_runner_stage|name: cedar|g' /opt/gitops/flux/cedar.yaml
cat /opt/gitops/flux/cedar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/cedar.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
