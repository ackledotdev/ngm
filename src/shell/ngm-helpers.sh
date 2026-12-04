# Source this in your shell configuration to enable helper functions for NGM.
#     eval "$(ngm-shell-init <alias> <cd-command>)"\
# <alias> - The alias you want to use for the 'ngmcd' function.
#           Leave empty to omit setting the alias.
# <cd-command> - The command to use for changing directories.
#                Leave empty to use the default 'cd' command.
#                Provided to support shell configurations that use
#                multiple cd commands, such as zoxide.
#
# The 'ngm-shell-init' command outputs this file's contents to stdout.
#
# Source: https://github.com/ackledotdev/ngm/blob/gitmaster/shellpers.sh

NGMCD_ALIAS="$1"
CD_COMMAND="${2:-cd}"

if [ -n "$NGMCD_ALIAS" ]; then
	eval "alias $NGMCD_ALIAS='ngmcd'"
fi

ngmcd() {
	local NICKNAME="$1"
	local REPO_PATH
	REPO_PATH=$(ngm dir "$NICKNAME" -q)
	NGM_STATUS_CODE=$?

	if [ -z "$NICKNAME" ]; then
			echo "ngmcd: No nickname provided." >&2
			return 1
	fi

	if [ -z "$REPO_PATH" ] || [ $NGM_STATUS_CODE -eq 2 ]; then
			echo "ngmcd: No registered repository found with nickname '$NICKNAME'." >&2
			return $NGM_STATUS_CODE
	elif [ ! -e "$REPO_PATH" ] || [ $NGM_STATUS_CODE -eq 3 ]; then
			echo "ngmcd: Repository path '$REPO_PATH' does not exist." >&2
			echo "$REPO_PATH"
			return $NGM_STATUS_CODE
	elif [ ! -d "$REPO_PATH" ]; then
			echo "ngmcd: Repository path '$REPO_PATH' is not a directory." >&2
			return 4
	elif [ $NGM_STATUS_CODE -eq 5 ]; then
			echo "ngmcd: Repository path '$REPO_PATH' does not contain a valid Git repository." >&2
			return $NGM_STATUS_CODE
	fi
	$CD_COMMAND "$REPO_PATH" || {
			echo "ngmcd: Failed to change directory to '$REPO_PATH'." >&2
			return 6
	}
}