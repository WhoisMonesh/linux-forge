```bash
grep -n 'legacy-se049.invalid' /opt/mesh/istio/vs-hr.yaml
sed -i 's|legacy-se049.invalid|hr.svc.cluster.local|g' /opt/mesh/istio/vs-hr.yaml
cat /opt/mesh/istio/vs-hr.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-hr.yaml` contained a drifted/misconfigured value (`legacy-se049.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
