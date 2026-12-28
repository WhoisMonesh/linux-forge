Inspect `/etc/vault/policies/cms.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/cms/*` without deleting the rest of the file.
