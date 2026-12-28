# Fix OOMKilled Low Memory Limit (bill)

Container **`api`** inside `/opt/k8s-fix/oom-bill.yaml` is repeatedly **`OOMKilled`** (exit code 137) due to a `16Mi` memory limit.

Raise the memory limit from `16Mi` to **`512Mi`**.
