```bash
grep -n 'LEGACY_RESOURCE_t006' /opt/terraform/resources/aws_route_table_pub_rt.tf
sed -i 's|LEGACY_RESOURCE_t006|resource "aws_route_table" "pub_rt"|g' /opt/terraform/resources/aws_route_table_pub_rt.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_route_table_pub_rt.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_route_table_pub_rt.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
