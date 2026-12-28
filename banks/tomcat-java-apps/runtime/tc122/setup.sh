#!/usr/bin/env bash
mkdir -p /opt/tomcat-admin/conf
cat <<'EOF' > /opt/tomcat-admin/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc122) -->
<Context>
  <Resource LEGACY_DRIFT_TC122 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/admin" />
</Context>
EOF
