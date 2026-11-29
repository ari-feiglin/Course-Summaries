#!/bin/bash

git_message="Topman update"
if [[ -n $* ]]; then
    git_message="$*"
fi

ignore="*.txt"
get="*.tex topology-of-manifolds.pdf update-git.sh askpass-git.sh"

get_args() {
    local -n args=$1
    args=()
    set -f
    for p in $2; do
        [ ${#args[@]} -gt 0 ] && args+=("-o")
        args+=("-name" "$p")
    done
    set +f
}

ignore_cmd=()
get_cmd=()

get_args ignore_cmd "$ignore"
get_args get_cmd "$get"

mapfile -d '' add_list < <(
    find . \( "${get_cmd[@]}" \) ! \( "${ignore_cmd[@]}" \) -print0
)

export GIT_ASKPASS="$(pwd)/askpass-git.sh"
export GIT_TERMINAL_PROMPT=0

git add -- "${add_list[@]}"
git commit -m "$git_message"
git push origin master

