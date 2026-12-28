Inspect `/etc/vault/policies/hook.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/hook/*` without deleting the rest of the file.
