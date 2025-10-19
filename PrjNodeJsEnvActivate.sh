#!/bin/bash

#[使用]
#PrjHome=/app/nodejs18prj source /prj/script/NodeJsPrjEnv/PrjNodeJsEnvActivate.sh 
#which yarn # /app/nvm/versions/node/v18.20.4/bin/yarn

set -eu
function PrjNodeJsEnvActivate() {

Remarshal=$HOME/.local/bin/remarshal
$Remarshal --version 2>&1 1>/dev/null ||  ( sudo apt install python3-pip && pip3 install remarshal )

[ ! -v PrjHome  ] && return 31
[ ! -d  $PrjHome  ] && return 34

sudo apt install -y jq
prjPATHForBash=$($Remarshal -i $PrjHome/PrjCfg.toml -if toml -of json | jq -r ".prjPATHForBash")
[ "X$prjPATHForBash" == "Xnull" ] && return 71
[ "X$prjPATHForBash" == "X" ] && return 73
export PATH=$prjPATHForBash

which yarn || return 67
yarn set version 4.7.0

#because of : reinstall os
NpmMirror=$($Remarshal -i $PrjHome/PrjCfg.toml -if toml -of json | jq -r ".NpmMirror")
yarn config set npmRegistryServer   $NpmMirror #https://registry.npmmirror.com

}

PrjNodeJsEnvActivate *@