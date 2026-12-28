#!/usr/bin/env bash
mkdir -p /opt/tomcat-forum/conf
cat <<'EOF' > /opt/tomcat-forum/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc152) -->
<Context>
  <Resource LEGACY_DRIFT_TC152 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/forum" />
</Context>
EOF
