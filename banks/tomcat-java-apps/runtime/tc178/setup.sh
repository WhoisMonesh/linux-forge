#!/usr/bin/env bash
mkdir -p /opt/tomcat-oauth/conf
cat <<'EOF' > /opt/tomcat-oauth/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc178) -->
<Context>
  <Resource LEGACY_DRIFT_TC178 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/oauth" />
</Context>
EOF
