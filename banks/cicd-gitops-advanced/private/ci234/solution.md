```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/nova.yaml
sed -i 's|legacy_runner_stage|name: nova|g' /opt/gitops/flux/nova.yaml
cat /opt/gitops/flux/nova.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/nova.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
