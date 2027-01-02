```bash
grep -n 'slo_budget_unbounded' /opt/chaos/pod/fed.yaml
sed -i 's|slo_budget_unbounded|name: kill-fed|g' /opt/chaos/pod/fed.yaml
cat /opt/chaos/pod/fed.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/fed.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
