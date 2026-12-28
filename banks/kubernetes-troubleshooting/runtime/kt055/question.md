# Fix CrashLoopBackOff Bad Command (job)

Kubernetes incident on **`job`**: fix `broken_cmd` in `/opt/k8s-fix/crash-job.yaml` to `command: ["/bin/sh"]`.
