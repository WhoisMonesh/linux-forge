#!/usr/bin/env bash
mkdir -p /opt/tomcat-images/conf
cat <<'EOF' > /opt/tomcat-images/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc161) -->
<Context>
  <Resource LEGACY_DRIFT_TC161 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/images" />
</Context>
EOF
