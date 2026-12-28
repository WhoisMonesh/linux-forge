Inspect `/etc/vault/policies/meta.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/meta/*` without deleting the rest of the file.
