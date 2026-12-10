# shellcheck shell=sh

if command -v oci >/dev/null 2>&1; then
  export OCI_CLI_CONFIG_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/oci/config"
  export OCI_CLI_RC_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/oci/oci_cli_rc"
fi
