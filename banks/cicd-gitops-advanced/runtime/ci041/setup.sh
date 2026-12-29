#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/lantern
cat <<'EOF' > /opt/gitops/gitlab/lantern/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-lante | cicd-gitops-advanced/ci041)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing lantern
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
