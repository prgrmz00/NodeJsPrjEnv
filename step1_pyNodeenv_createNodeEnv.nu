
#!/usr/bin/nushell

#【描述】  步骤1. 以 pyNodeenv 创建 NodeEnv环境
# [输出]  pcf.prjPATH

source /prj/script/NodeJsPrjEnv/PrjCfg.nu
use /prj/script/NodeJsPrjEnv/base/PATH_init.nu MUt
source /prj/script/NodeJsPrjEnv/util.nu
#提供函数 OsCheck, dos2unix_dir,     
use /prj/script/NodeJsPrjEnv/base/Must.nu MUt
# 激活conda_env 
source /prj/script/NodeJsPrjEnv/alias__condaEnvActivate.nu
source /prj/script/NodeJsPrjEnv/step2_prjNodeEnv_basicTool_install.nu




def step1_pyNodeenv_createNodeEnv [ PrjHome: string, NodeVer: string ] {
#let PrjHome = "/app/nodejs18prj"
#let NodeVer = "18.20.3"
^echo $"PrjHome=($PrjHome), NodeVer=($NodeVer) "
#njsGVar==nodejs global var

#删除项目配置
delPrjCfg $PrjHome

let pcf: record = (alias__condaEnvActivate $PrjHome )
# ^$pcf._CondaPy --help
# ^$pcf.Pip --help


#项目配置 写入字段NodeVer
let pcf: record = (saveReadPrjCfg $PrjHome {NodeVer: $NodeVer  } )


$env.PATH  =  (MUt PATH_init_append)

^echo "[命令描述] 新建nodejs项目环境"
#提供导出变量 OpFlow


# git 提交、检出  都 不转换 换行符, 否则 在 微软windows、linux 之间切换 会导致 换行符 不一行
git config --global core.autocrlf false

#不用自带激活脚本,理由是若set -x会刷屏
# source /app/Miniconda3-py310_22.11.1-1/bin/activate 


#安装nodeenv
# https://github.com/ekalinin/nodeenv.git
let _nodeenv_ver = "nodeenv==1.9.1"
^$pcf.Pip --quiet install -i https://mirrors.tuna.tsinghua.edu.cn/pypi/web/simple  $_nodeenv_ver
####
^$pcf.Nodeenv --version out>/dev/null err>/dev/null #1.9.1

#淘宝nodejs安装包下载镜像
let npmmirror_taobao = "https://registry.npmmirror.com/-/binary/node"
let pcf: record = (saveReadPrjCfg $PrjHome {npmmirror_taobao: $npmmirror_taobao  } )
let pcf: record = (saveReadPrjCfg $PrjHome {NODEJS_ORG_MIRROR: $npmmirror_taobao  } )

#用法文本
let _usageTxt = "[命令语法错误],正确语法为: 
main.sh  /nodejs_prj_home  nodejs版本
以下通过nodeenv显示 nodejs版本 列表(后20行)..."

# PrjHome=/app/nodejs18prj
# NodeVer=18.20.3


#用到的一些变量
let NodejsEnvName = $".node_env_v($pcf.NodeVer)@((OsCheck).OsName)"
let pcf: record = (saveReadPrjCfg $PrjHome {NodejsEnvName: $NodejsEnvName  })

let $PrjNodeHome = $"($PrjHome)/($pcf.NodejsEnvName)"
let pcf: record = (saveReadPrjCfg $PrjHome {PrjNodeHome: $PrjNodeHome  })

let _node_modules = $"($PrjHome)/node_modules"

let _msg10 = "删除现有NodeJs项目环境 [$_PrjNodeHome]  [$_node_modules]:"
#清理现有环境, 目录只为当前指定版本
^echo $_msg10
^rm -frv $PrjNodeHome | ^wc -l 
#清理现有node_modules
^rm -frv $_node_modules | ^wc -l

#若项目目录不存在，则新建
if (^test   -e $PrjHome |MUt ExitBad) { ^mkdir $PrjHome } 

#若项目目录非目录，则报错退出
MUt Must_closure {^test -d $PrjHome} 3 "错误代码[$_Err3], PrjHome非目录[$PrjHome]"

#写py依赖文件
let _pyReqF = $"($PrjHome)/requirements.txt"
if   ( ^grep $_nodeenv_ver $_pyReqF err> /dev/null | MUt ExitBad) { ^echo $_nodeenv_ver | ^tee -a $_pyReqF }


cd $PrjHome #进入项目目录

#安装的nodejs环境
# 试淘宝镜像 
^$pcf.Nodeenv  --mirror $pcf.npmmirror_taobao --node $pcf.NodeVer $NodejsEnvName

#淘宝镜像 新域名  https://registry.npmmirror.com/binary.html?path=node/v18.20.3/
#淘宝镜像 旧域名 已经废弃 https://npm.taobao.org/mirrors/node/ 

#不用自带激活脚本
# source .node_env_v18.20.3/bin/activate

#激活nodejs环境
# _PrjNodeHome=/app/nodejs18prj/.node_env_v18.20.3
let  NodeBin = $"($pcf.PrjNodeHome)/bin"
let pcf: record = (saveReadPrjCfg $PrjHome {NodeBin: $NodeBin  })

let prjPATH  =  (MUt PATH_init_prepend $"($pcf.NodeBin)") #排除系统自带的node环境的污染

let pcf: record = (saveReadPrjCfg $PrjHome {prjPATH: $prjPATH  })
let pcf: record = (saveReadPrjCfg $PrjHome {prjPATHForBash: ($prjPATH | str join ":")  })

#输出: pcf.prjPATH
}
