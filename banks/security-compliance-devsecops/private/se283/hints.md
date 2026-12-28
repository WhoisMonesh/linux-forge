Inspect `/etc/vault/policies/fed.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/fed/*` without deleting the rest of the file.
