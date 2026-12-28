#!/usr/bin/env bash
mkdir -p /opt/tomcat-catalog/conf
cat <<'EOF' > /opt/tomcat-catalog/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc132) -->
<Context>
  <Resource LEGACY_DRIFT_TC132 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/catalog" />
</Context>
EOF
