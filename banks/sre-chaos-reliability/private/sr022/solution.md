```bash
grep -n 'slo_budget_unbounded' /opt/chaos/pod/cli.yaml
sed -i 's|slo_budget_unbounded|name: kill-cli|g' /opt/chaos/pod/cli.yaml
cat /opt/chaos/pod/cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/cli.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
