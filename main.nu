#!/usr/bin/nushell

#【描述】 以nodeenv(1.9.1)新建nodejs项目环境
#【备注】  支持的执行环境: ubuntu22.04  
#【依赖】   
#【术语】 
#【用法举例】 
#新建项目 /app/nodejs18prj , 并在项目目录下新建nodejs-v18.20.3环境
#1. bash下(无tab_tab自动完成提醒):  
#   nushell  /prj/script/NodeJsPrjEnv/main.nu    --PrjHome /app/nodejs18prj/ --NodeVer  18.20.3
#2. nushell下(有tab_tab自动完成提醒):  
#/usr/bin/nushell
#source  /prj/script/NodeJsPrjEnv/main.nu
#new_NodeJsPrjEnv --两次tab有参数提醒

source /prj/script/NodeJsPrjEnv/PrjCfg.nu
use /prj/script/NodeJsPrjEnv/base/Must.nu MUt
# 激活conda_env 
source /prj/script/NodeJsPrjEnv/mirrorCfg.nu
source /prj/script/NodeJsPrjEnv/step2_prjNodeEnv_basicTool_install.nu


source /prj/script/NodeJsPrjEnv/step1_pyNodeenv_createNodeEnv.nu

 use /prj/script/NodeJsPrjEnv/base/Must.nu MUt

def _assert_IsDir [ dirPath: string ] {
let errMsg175 = $"目录路径不存在或非目录,请工建立该目录.（理由是 一般项目是 建立在已经存在的git仓库目录中）。  dirPath='($dirPath)'";
MUt Must_true  (^test -d $dirPath |MUt ExitOk)  175 $errMsg175;
}

def main [ --PrjHome: string, --NodeVer: string ] {
    new_NodeJsPrjEnv --PrjHome $PrjHome  --NodeVer $NodeVer;
}

def _PrjHome_completion [] { ["/app/nodejs18prj", "'nodejs项目所在目录(请事先人工建立该目录)'" ] }
def _NodeVer_completion [] { ["18.20.7", "'/app/Miniconda3-py310_22.11.1-1/bin/nodeenv --mirror https://registry.npmmirror.com/-/binary/node --list #可列出nodejs版本们'" ] }

def new_NodeJsPrjEnv [ --PrjHome: string@_PrjHome_completion, --NodeVer: string@_NodeVer_completion ] {

#断言项目目录存在: 
_assert_IsDir $PrjHome;

#步骤1. 以 pyNodeenv 创建 NodeEnv环境
#输出: pcf.prjPATH
step1_pyNodeenv_createNodeEnv $PrjHome $NodeVer

let pcf: record = (mirrorCfg $PrjHome)

#步骤2:  对 nodejs项目环境 安装 基本工具 
#主输入: pcf.prjPATH
with-env { PATH: $pcf.prjPATH } {  step2_prjNodeEnv_basicTool_install $PrjHome; }

}
