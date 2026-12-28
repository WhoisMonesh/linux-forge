```bash
grep -n 'legacy-se055.invalid' /opt/mesh/istio/vs-job.yaml
sed -i 's|legacy-se055.invalid|job.svc.cluster.local|g' /opt/mesh/istio/vs-job.yaml
cat /opt/mesh/istio/vs-job.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-job.yaml` contained a drifted/misconfigured value (`legacy-se055.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
