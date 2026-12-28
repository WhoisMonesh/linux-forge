# Fix CrashLoopBackOff Bad Command (cdn)

Kubernetes monitoring reported an unhealthy workload associated with manifest **`/opt/k8s-fix/crash-cdn.yaml`**.

**Tasks:**
1. Diagnose the current cluster status with `kubectl get pods -A` and inspect `/opt/k8s-fix/crash-cdn.yaml`.
2. Identify the misconfiguration and update the manifest so the required setting is **`command: ["/bin/sh"]`**.
3. Preserve the full manifest structure and re-check `kubectl get pods -A` and `cat /opt/k8s-fix/crash-cdn.yaml`.
