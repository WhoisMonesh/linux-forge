#!/usr/bin/env bash
mkdir -p /opt/tomcat-graphql/conf
cat <<'EOF' > /opt/tomcat-graphql/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc156) -->
<Context>
  <Resource LEGACY_DRIFT_TC156 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/graphql" />
</Context>
EOF
