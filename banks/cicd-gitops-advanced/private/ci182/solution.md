```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/beta.yaml
sed -i 's|legacy_runner_stage|name: beta|g' /opt/gitops/flux/beta.yaml
cat /opt/gitops/flux/beta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/beta.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
