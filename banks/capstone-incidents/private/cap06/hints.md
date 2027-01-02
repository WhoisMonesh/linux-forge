**Where to look:** Inspect `/opt/terraform/prod/main.tf` and `/opt/terraform/prod/variables.tf`.

---

**How to inspect:** Run `cd /opt/terraform/prod && terraform validate` to reproduce the failure.

---

**Fix strategy:** Replace `legacy_backend_block` with `resource "aws_vpc" "prod"` and rename `legacy_region_var` to `aws_region`.
