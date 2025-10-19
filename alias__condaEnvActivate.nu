#!/usr/bin/nushell

#【描述】  miniconda激活环境
#【备注】  不用自带激活脚本,理由是若set -x会刷屏
#【依赖】   
#【术语】 
#【用法举例】  
# source /prj/script/NodeJsPrjEnv/alias__condaEnvActivate.nu
# let pcf = (alias__condaEnvActivate "/app/nodejs18prj/")
# ^$pcf._CondaPy --help
# ^$pcf.Pip --help


source /prj/script/NodeJsPrjEnv/PrjCfg.nu

def alias__condaEnvActivate [PrjHome: string] {


let pcf: record = (saveReadPrjCfg $PrjHome {_CondaHome: "/app/Miniconda3-py310_22.11.1-1"})
let pcf: record = (saveReadPrjCfg $PrjHome {_CondaBin: $"($pcf._CondaHome)/bin" })
let pcf: record = (saveReadPrjCfg $PrjHome {_CondaActv: $"($pcf._CondaBin)/activate" })
let pcf: record = (saveReadPrjCfg $PrjHome {_CondaPip: $"($pcf._CondaBin)/pip" })
let pcf: record = (saveReadPrjCfg $PrjHome {_CondaPy: $"($pcf._CondaBin)/python" })
let pcf: record = (saveReadPrjCfg $PrjHome {fullPath_nodeenv: $"($pcf._CondaBin)/nodeenv" })
let pcf: record = (saveReadPrjCfg $PrjHome {Nodeenv: $pcf.fullPath_nodeenv })
let pcf: record = (saveReadPrjCfg $PrjHome {Python: $pcf._CondaPy })
let pcf: record = (saveReadPrjCfg $PrjHome {Pip: $pcf._CondaPip })


echo "激活conda_env :
^$pcf._CondaPy --help
^$pcf._CondaPip --help
"

  return $pcf;
}




