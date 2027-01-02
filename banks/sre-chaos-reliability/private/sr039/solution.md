```bash
grep -n 'slo_budget_unbounded' /opt/chaos/pod/flow.yaml
sed -i 's|slo_budget_unbounded|name: kill-flow|g' /opt/chaos/pod/flow.yaml
cat /opt/chaos/pod/flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/flow.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
