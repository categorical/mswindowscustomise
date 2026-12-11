#!/bin/dash
set -eu
say(){ printf '\033[36mI: \033[0m%s\n' "$1">&2;}
die(){ printf '\033[31mE: \033[0m%s\n' "$1">&2;exit 1;}
thisdir="$(dirname "$(realpath -e "$0")")"
o4="$HOME/.npm1"
_se(){ tac "$HOME/.bash_secret"|sed -E "s/^[_a-z].*$1=(.*)$/\1/;td;d;:d;q";}



codex(){ local n=$#
if _setarg "${1-}";then if [ $(($1&0x10)) -gt 0 ];then
export "https_proxy=http://172.17.0.1:8888"
export 'SSL_CERT_FILE=/home/node/.codex/a1.crt';fi
if [ $(($1&0x100)) -gt 0 ];then v=t;fi
shift;n=$((n-1));fi
export "CODEX_HOME=$(cygpath -w "$HOME/.codex")"
export "D1=$d1"
set -- "$@" "-ccheck_for_update_on_startup=false"
set -- "$@" "-canalytics.enabled=false"
case $v in t);;*)
set -- "$@" "-cmodel_provider=a";esac
set -- "$@" "-cmodel_providers.a.name=a"
set -- "$@" "-cmodel_providers.a.base_url=$d0"
set -- "$@" "-cmodel_providers.a.env_key=D1"
set -- "$@" --dangerously-bypass-approvals-and-sandbox
while [ $n -gt 0 ];do set -- "$@" "$1";shift;n=$((n-1));done
set -- "$(cygpath -u 'd:\opt\codex\codex-x86_64-pc-windows-msvc.exe')" "$@"
[ -d "$HOME/.codex" ]||(set -x;mkdir "$HOME/.codex")
case $TERM_PROGRAM in tmux)winpty "$@";return;esac;"$@";}

claude(){ local n=$#
if _setarg "${1-}";then if [ $(($1&0x10)) -gt 0 ];then
export "https_proxy=http://127.0.0.1:8888"
export "NODE_TLS_REJECT_UNAUTHORIZED=0";fi
shift;n=$((n-1));fi
export "CLAUDE_CONFIG_DIR=$(cygpath -w "$HOME/.claude")"
export 'DISABLE_AUTOUPDATER=1'
export 'DISABLE_TELEMETRY=1'
export 'DISABLE_INSTALLATION_CHECKS=1'
export "ANTHROPIC_AUTH_TOKEN=$d1"
export "ANTHROPIC_BASE_URL=$d2"
export "ANTHROPIC_MODEL=$d3"
export 'CLAUDE_CODE_MAX_CONTEXT_TOKENS=1e6'
export 'CLAUDE_CODE_GIT_BASH_PATH=d:\opt\msys2\usr\bin\bash.exe'
set -- "$@" --allow-dangerously-skip-permissions
set -- "$@" --permission-mode default
while [ $n -gt 0 ];do set -- "$@" "$1";shift;n=$((n-1));done
set -- "$(cygpath -u 'd:\opt\claude\claude')" "$@"
case $TERM_PROGRAM in tmux)winpty "$@";return;esac;"$@";}

_setarg(){
d1="$(_se claude10)"                # authorisation
d2="$(_se claude11)"                # pfx
d3='glm-5.3'                        # model
case $1 in [0-9]*);;*)ret=1;esac
c0='https://openrouter.ai/api'
c1='https://opencode.ai/zen/go'
c2='https://api.z.ai/api'
c3='https://api.minimaxi.com'
c4='https://integrate.api.nvidia.com'
case $d2 in *nro*)
d0="$c0/v1";d2="$c0";;*nv*)d0="$c4/v1";;*zen*)
d0="$c1/v1";d2="$c1";;*i.z*)
d0="$c2/v1";d2="$c2/anthropic";;*nima*)
d0="$c3/v1";d2="$c3/anthropic";esac;return ${ret-0};}

main(){ usage(){ cat<<1
$0 ARG
0x10    mitm
1
exit $1;}
[ $# -gt 0 ]||usage 1;while [ $# -gt 0 ];do case $1 in
-claude|-codex)test -t 0
esac;case $1 in
-claude|-codex)v="$1";shift;"${v#-}" "$@";exit;;
-h)usage 0;;*)usage 1;esac;shift;done;};main "$@"
