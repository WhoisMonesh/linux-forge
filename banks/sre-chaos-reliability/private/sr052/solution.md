```bash
grep -n 'slo_budget_unbounded' /opt/chaos/pod/img.yaml
sed -i 's|slo_budget_unbounded|name: kill-img|g' /opt/chaos/pod/img.yaml
cat /opt/chaos/pod/img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/img.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
