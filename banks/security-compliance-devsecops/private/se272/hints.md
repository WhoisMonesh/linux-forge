Inspect `/etc/vault/policies/core.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/core/*` without deleting the rest of the file.
