Inspect `/etc/vault/policies/grpc.hcl` first to locate the drifted setting. Update the line so it enforces `secret/data/grpc/*` without deleting the rest of the file.
