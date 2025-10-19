#!/usr/bin/nushell

#[使用]
#source /prj/script/NodeJsPrjEnv/mirrorCfg.nu
# let pcf = (mirrorCfg "/app/nodejs18prj/")
#^echo $pcf.NpmMirror


source /prj/script/NodeJsPrjEnv/PrjCfg.nu

def mirrorCfg [PrjHome: string] {


# NpmMirrorTaobaoOld=https://registry.npm.taobao.org/ #淘宝旧地址，已废弃
let NpmMirror = "https://registry.npmmirror.com/" #淘宝新地址

let pcf: record = (saveReadPrjCfg $PrjHome {NpmMirror: $NpmMirror})

return $pcf;

}

