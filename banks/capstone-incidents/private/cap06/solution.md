```bash
sed -i 's|deprecated_tf_block|resource "aws_vpc" "prod"|g' /opt/terraform/prod/main.tf
sed -i 's|deprecated_var|aws_region|g' /opt/terraform/prod/variables.tf
cd /opt/terraform/prod && terraform validate
```

**Root cause & fix:** Invalid placeholder blocks prevented Terraform from parsing and planning the production VPC module.
