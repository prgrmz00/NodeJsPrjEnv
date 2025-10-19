#!/usr/bin/nushell

#[使用]
#nushell /prj/script/NodeJsPrjEnv/unit_test/PrjCfg_test.nu

source /prj/script/NodeJsPrjEnv/PrjCfg.nu
delPrjCfg "/app/nodejs18prj/"
savePrjCfg "/app/nodejs18prj/" {NodeVer: "18.20.3"  }
readPrjCfg "/app/nodejs18prj/"
let pcf: record = (readPrjCfg "/app/nodejs18prj/")
savePrjCfg "/app/nodejs18prj/" {OpFlowTxt: "新加字段"}
let pcf: record = (saveReadPrjCfg "/app/nodejs18prj/" {NodeVer: "19.x"})
^echo $pcf.NodeVer #打印 19.x
cat "/app/nodejs18prj/PrjCfg.toml"
#输出:
# NodeVer = "19.x"
# OpFlowTxt = "新加字段"