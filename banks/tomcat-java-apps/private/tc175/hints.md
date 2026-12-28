Inspect `/opt/tomcat-metrics/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/metricsDS"` without deleting the rest of the file.
