#!/bin/bash

LOG_FILE="/var/log/hardening_errors.log"
exec 2>>"$LOG_FILE"


echo "Hardening begin at $(date +"%Y-%m-%d %H:%M:%S")"

MODE=""
usage() {
  echo "Usage: $0 [OPTIONS]"
  echo "Options:"
  echo "--mode audit|remediate"
}

while [[ $# -gt 0 ]]; do
  case $1 in
    --mode)
      MODE="$2"
      shift 2
      ;;
    *)
      usage
      exit 0
      ;;
  esac
done

if [[ "$MODE" == "audit" ]]; then
    # Package management
    /home/user/hardening-scripts/package-mgmt/audit.sh
    /home/user/hardening-scripts/package-mgmt/audit-chrony.sh

    # Password policies
    /home/user/hardening-scripts/password-policies/pam-unix/audit-pam-unix.sh
    /home/user/hardening-scripts/password-policies/password-quality/audit-password-quality.sh
    /home/user/hardening-scripts/password-policies/pw-history/audit-pw-history.sh
    /home/user/hardening-scripts/password-policies/pw-faillock/audit-pw-faillock.sh

    # Privilege escalation
    /home/user/hardening-scripts/prvlg-escalation/audit-prvlg.sh

    # System maintenance
    /home/user/hardening-scripts/System_Maintenance/system_file_permissions/audit_system_file_permissions.sh
    /home/user/hardening-scripts/System_Maintenance/user_group_settings/audit_user_group_settings.sh

    # Unused services
    /home/user/hardening-scripts/unsued-services/client-services/audit-client-services.sh
    /home/user/hardening-scripts/unsued-services/server-services/audit-services.sh

    # User accounts & environment
    /home/user/hardening-scripts/user-accounts-env/default-env/audit-default-env.sh
    /home/user/hardening-scripts/user-accounts-env/root-system-accounts/audit-root-system.sh

   
elif [[ "$MODE" == "remediate" ]]; then
    # Package management
    /home/user/hardening-scripts/package-mgmt/remediation.sh

    # Password policies
    /home/user/hardening-scripts/password-policies/pam-unix/remediation-pam-unix.sh
    /home/user/hardening-scripts/password-policies/password-quality/remediation-password-quality.sh
    /home/user/hardening-scripts/password-policies/pw-history/remediation-pw-history.sh
    /home/user/hardening-scripts/password-policies/pw-faillock/remediation-pw-faillock.sh

    # Privilege escalation
    /home/user/hardening-scripts/prvlg-escalation/remediation-prvlg.sh

    # System maintenance
    /home/user/hardening-scripts/System_Maintenance/system_file_permissions/remediation_system_file_permissions.sh
    /home/user/hardening-scripts/System_Maintenance/user_group_settings/remediation_user_group_settings.sh

    # Unused services
    /home/user/hardening-scripts/unsued-services/client-services/remediation-client-services.sh
    /home/user/hardening-scripts/unsued-services/server-services/remediation-services.sh

    # User accounts & environment
    /home/user/hardening-scripts/user-accounts-env/default-env/remediation-default-env.sh
    /home/user/hardening-scripts/user-accounts-env/root-system-accounts/remediation-root-system.sh


else 
    echo "Invalid Mode : $MODE"
    usage
    exit 1
fi

echo "Hardening Completed at $(date +"%Y-%m-%d %H:%M:%S")"

