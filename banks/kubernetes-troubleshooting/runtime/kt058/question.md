# Fix CrashLoopBackOff Bad Command (log)

Kubernetes incident on **`log`**: fix `broken_cmd` in `/opt/k8s-fix/crash-log.yaml` to `command: ["/bin/sh"]`.
