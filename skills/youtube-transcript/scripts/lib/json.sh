# Sourced by request_code.sh and save_key.sh. Escapes a value we did not choose
# (an email, a name, a code) for use inside a JSON string: backslashes and
# double quotes are escaped, control characters become spaces.
json_escape() {
    printf '%s' "$1" | tr '\000-\037' ' ' | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g'
}
