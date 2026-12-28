Inspect `/etc/vault/policies/log.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/log/*` without deleting the rest of the file.
