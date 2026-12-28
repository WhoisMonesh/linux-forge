Inspect `/etc/vault/policies/api.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/api/*` without deleting the rest of the file.
