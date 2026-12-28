#!/usr/bin/env bash
mkdir -p /opt/tomcat-gateway/conf
cat <<'EOF' > /opt/tomcat-gateway/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc154) -->
<Context>
  <Resource LEGACY_DRIFT_TC154 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/gateway" />
</Context>
EOF
