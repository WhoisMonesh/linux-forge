```bash
grep -n 'legacy-se040.invalid' /opt/mesh/istio/vs-form.yaml
sed -i 's|legacy-se040.invalid|form.svc.cluster.local|g' /opt/mesh/istio/vs-form.yaml
cat /opt/mesh/istio/vs-form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-form.yaml` contained a drifted/misconfigured value (`legacy-se040.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
