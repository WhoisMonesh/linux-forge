Inspect `/etc/vault/policies/iam.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/iam/*` without deleting the rest of the file.
