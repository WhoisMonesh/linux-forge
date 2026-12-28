# Fix Service Selector Mismatch (auth)

Kubernetes monitoring reported an unhealthy workload associated with manifest **`/opt/k8s-fix/svc-auth.yaml`**.

**Tasks:**
1. Diagnose the current cluster status with `kubectl get pods -A` and inspect `/opt/k8s-fix/svc-auth.yaml`.
2. Identify the misconfiguration and update the manifest so the required setting is **`app: auth`**.
3. Preserve the full manifest structure and re-check `kubectl get pods -A` and `cat /opt/k8s-fix/svc-auth.yaml`.
