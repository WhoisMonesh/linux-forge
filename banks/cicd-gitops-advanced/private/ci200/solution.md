```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/crown.yaml
sed -i 's|legacy_runner_stage|name: crown|g' /opt/gitops/flux/crown.yaml
cat /opt/gitops/flux/crown.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/crown.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
