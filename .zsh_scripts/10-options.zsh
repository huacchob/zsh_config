typeset -a ls_options
typeset -a grep_options

setopt append_history
setopt share_history
setopt extended_history
setopt histignorespace
setopt auto_cd
setopt extended_glob
setopt longlistjobs
setopt notify
setopt hash_list_all
setopt completeinword
setopt nohup
setopt auto_pushd
setopt nobeep
setopt pushd_ignore_dups
setopt noglobdots
setopt noshwordsplit
setopt unset

if ls --color=auto / >/dev/null 2>&1; then
    ls_options+=(--color=auto)
elif ls -G / >/dev/null 2>&1; then
    ls_options+=(-G)
fi

if grep --color=auto -q "a" <<< "a" >/dev/null 2>&1; then
    grep_options+=(--color=auto)
fi
