```bash
grep -n 'slo_budget_unbounded' /opt/chaos/pod/git.yaml
sed -i 's|slo_budget_unbounded|name: kill-git|g' /opt/chaos/pod/git.yaml
cat /opt/chaos/pod/git.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/git.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
