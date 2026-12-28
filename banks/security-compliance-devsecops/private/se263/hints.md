Inspect `/etc/vault/policies/cache.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/cache/*` without deleting the rest of the file.
