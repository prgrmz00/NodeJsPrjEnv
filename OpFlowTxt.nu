#!/usr/bin/nushell

#[用法举例] 
#  source /prj/script/NodeJsPrjEnv/OpFlowTxt.nu ; let op_flow_txt = (OpFlowTxt)

#外nushell 内bash
def OpFlowTxt [ PrjHome:string  ] {
    
# let pcf: record = (readPrjCfg $PrjHome);

let op_flow_txt = $"""
#(ansi yellow)[nodejs项目环境流程]   (ansi reset)

#(ansi yellow_bold)[nodejs项目环境流程]  #1~2. 新建项目nodejs环境  [刚已做,勿复做] (ansi reset)
#步骤1. 以 pyNodeenv 创建 NodeEnv环境
#步骤2:  对 nodejs项目环境 安装 基本工具 
nushell  /prj/script/NodeJsPrjEnv/main.nu    --PrjHome /app/nodejs18prj/ --NodeVer  18.20.3


#(ansi yellow_bold)[2B. nushell下,  激活项目环境]  [现由此始] (ansi reset)
/usr/bin/nushell #启动nushell
source /prj/script/NodeJsPrjEnv/PrjNodeJsEnvActivate.nu
$env.PATH = \(PrjNodeJsEnvActivate  --PrjHome /app/nodejs18prj\)
which yarn

#(ansi yellow_bold)[3. vite创建项目vue-ts脚手架]  (ansi reset)
cd /tmp
yarn create vite ncre --template vue-ts --overwrite
cat  /tmp/ncre/package.json
touch /tmp/ncre/yarn.lock  #此行解决 移动目录后yarn时报错: 'Usage Error: The nearest package directory \(/app/nodejs18prj\) doesn't seem to be part of the project declared in /home/z'
^mv --verbose /tmp/ncre/* /app/nodejs18prj/ #移动目录
## --overwrite选项参见 https://github.com/vitejs/vite/blob/e49a3b523c8894e8e0df766642999a944e0148ef/packages/create-vite/src/index.ts#L346

#(ansi yellow_bold)[4. 启动项目]  (ansi reset)
cd /app/nodejs18prj
yarn ; yarn dev

#可选:希望 create-vite 版本号是 6.3.1, 否则打印警告消息
source /prj/script/NodeJsPrjEnv/_ver_mismatch_warning_print__create_vite.nu
_ver_mismatch_warning_print__create_vite /app/nodejs18prj
""";


return $op_flow_txt;
}