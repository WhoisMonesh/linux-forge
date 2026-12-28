#!/usr/bin/env bash
mkdir -p /opt/tomcat-downloads/conf
cat <<'EOF' > /opt/tomcat-downloads/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc142) -->
<Context>
  <Resource LEGACY_DRIFT_TC142 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/downloads" />
</Context>
EOF
