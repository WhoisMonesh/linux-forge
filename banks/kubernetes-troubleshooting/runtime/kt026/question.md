# Fix CrashLoopBackOff Bad Command (cron)

Kubernetes incident on **`cron`**: fix `broken_cmd` in `/opt/k8s-fix/crash-cron.yaml` to `command: ["/bin/sh"]`.
