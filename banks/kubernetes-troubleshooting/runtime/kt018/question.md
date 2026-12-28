# Fix CrashLoopBackOff Bad Command (cdn)

Kubernetes incident on **`cdn`**: fix `broken_cmd` in `/opt/k8s-fix/crash-cdn.yaml` to `command: ["/bin/sh"]`.
