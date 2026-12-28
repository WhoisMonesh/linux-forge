Inspect `/etc/vault/policies/cdn.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/cdn/*` without deleting the rest of the file.
