#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/falcon
cat <<'EOF' > /opt/gitops/gitlab/falcon/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-falco | cicd-gitops-advanced/ci025)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing falcon
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
