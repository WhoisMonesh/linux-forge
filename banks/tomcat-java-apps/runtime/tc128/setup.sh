#!/usr/bin/env bash
mkdir -p /opt/tomcat-billing/conf
cat <<'EOF' > /opt/tomcat-billing/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc128) -->
<Context>
  <Resource LEGACY_DRIFT_TC128 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/billing" />
</Context>
EOF
