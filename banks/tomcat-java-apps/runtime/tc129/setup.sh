#!/usr/bin/env bash
mkdir -p /opt/tomcat-blog/conf
cat <<'EOF' > /opt/tomcat-blog/conf/context.xml
<?xml version="1.0" encoding="UTF-8"?>
<!-- Managed XML configuration: context.xml (tc129) -->
<Context>
  <Resource LEGACY_DRIFT_TC129 auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/blog" />
</Context>
EOF
