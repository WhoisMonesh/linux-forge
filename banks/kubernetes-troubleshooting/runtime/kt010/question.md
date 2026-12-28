# Fix CrashLoopBackOff Bad Command (batch)

Kubernetes incident on **`batch`**: fix `broken_cmd` in `/opt/k8s-fix/crash-batch.yaml` to `command: ["/bin/sh"]`.
