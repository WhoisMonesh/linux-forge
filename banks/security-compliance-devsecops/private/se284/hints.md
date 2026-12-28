Inspect `/etc/vault/policies/file.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/file/*` without deleting the rest of the file.
