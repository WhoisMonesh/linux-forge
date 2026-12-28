Inspect `/etc/vault/policies/data.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/data/*` without deleting the rest of the file.
