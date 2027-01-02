```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/delta.yaml
sed -i 's|legacy_runner_stage|name: delta|g' /opt/gitops/flux/delta.yaml
cat /opt/gitops/flux/delta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/delta.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
