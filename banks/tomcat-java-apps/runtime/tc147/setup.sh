#!/usr/bin/env bash
mkdir -p /opt/tomcat-feed/conf
cat <<'EOF' > /opt/tomcat-feed/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc147) -->
<Context>
  <Resource LEGACY_DRIFT_TC147 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/feed" />
</Context>
EOF
