Inspect `/opt/tomcat-audit/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/auditDS"` without deleting the rest of the file.
