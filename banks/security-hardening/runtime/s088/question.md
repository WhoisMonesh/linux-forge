# Audit Rule: Watch /etc/nginx

Compliance scan reported a policy violation on **`Audit Rule: Watch /etc/nginx`**. A full configuration file is already staged at **`/etc/audit/rules.d/nginx.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/nginx.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/nginx/ -p wa -k web`**.
- Preserve the rest of the existing file structure and verify the change before grading.
