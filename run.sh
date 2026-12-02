#!/usr/bin/env bash
set -euo pipefail

cif [ "${1:-}" = "destroy" ]; then
  terraform -chdir="${INFRA_DIR}" destroy -auto-approve
  exit 0
fi

docker build -t net2008-pa3:1.0 app

# im making a new evdience folder in case of running 
mkdir -p evidence

terraform -chdir=infra init
terraform -chdir=infra apply -auto-approve | tee evidence/terraform_apply.txt

REPORT_URL=$(terraform -chdir=infra output -raw report_url)
STUDENT_ID=$(terraform -chdir=infra output -raw student_id_last4)

#docker wait pa3-app >/dev/null

ansible-playbook -i ansible/inventory.ini ansible/site.yml -e "student_id_last4=${STUDENT_ID}" >/dev/null
ansible-playbook -i ansible/inventory.ini ansible/site.yml -e "student_id_last4=${STUDENT_ID}" | tee evidence/ansible_run2.txt

python3 tools/check_report.py "${REPORT_URL}" | tee evidence/check_report.txt
curl -fsS "${REPORT_URL}/summary.json" -o evidence/summary.json