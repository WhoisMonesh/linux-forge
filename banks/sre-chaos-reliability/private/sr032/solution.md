```bash
grep -n 'slo_budget_unbounded' /opt/chaos/pod/etl.yaml
sed -i 's|slo_budget_unbounded|name: kill-etl|g' /opt/chaos/pod/etl.yaml
cat /opt/chaos/pod/etl.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/etl.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
