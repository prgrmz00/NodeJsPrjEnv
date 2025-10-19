#!/usr/bin/nushell

#【描述】   对 nodejs项目环境 安装 基本工具 
#【备注】  支持的执行环境: ubuntu22.04 
#[使用] 请参考他中的调用语句 /prj/script/NodeJsPrjEnv/main.nu

source /prj/script/NodeJsPrjEnv/PrjCfg.nu
source /prj/script/NodeJsPrjEnv/OpFlowTxt.nu
use /prj/script/NodeJsPrjEnv/base/Must.nu MUt
# 激活conda_env 
source /prj/script/NodeJsPrjEnv/mirrorCfg.nu
source /prj/script/NodeJsPrjEnv/_assert_NodeBin_which.nu



def _ver_mismatch_warning_print [ ver_obj: string, ver_cur: string, name: string ] {
#希望 版本号 ver_cur == ver_obj, 否则打印警告消息
let warning_msg =  $"(ansi yellow_bold)[警告:版本不匹] ($name)版本=($ver_cur) (ansi reset)   预期版本 ($ver_obj)";
if $ver_cur != $ver_obj { print $warning_msg; }
}

def step2_prjNodeEnv_basicTool_install [ PrjHome: string ] {

^echo $"[提醒] 清理yarn目录:    ^rm -fr  ~/.yarnrc.yml  ~/node_modules ~/package.json ~/package-lock.json $PrjHome/package.json $PrjHome/package-lock.json   ~/.cache/yarn/    ~/.config/yarn/global/  ~/.yarn/  ~/.npm/ ~/.cache/node/  ~/.yarnrc  ";

cd $PrjHome;

  let pcf: record = (readPrjCfg $PrjHome);

  _assert_NodeBin_which_node_npm $PrjHome ;

^node --version #v18.20.3



let pcf: record = (mirrorCfg $PrjHome)
#^echo $pcf.NpmMirror

#问题及结论:  yarn 有离线 在线之分, 当 yarn 无法在线了 会有 报错 "info There appears to be trouble with your network connection. Retrying..."
#解决: yarn --offiline 即可解决该报错

let op_flow_txt = (OpFlowTxt $PrjHome)
#修改PATH是方便其他命令从PATH中检测到本node .     单纯使用node,并不需要修改PATH

# 希望 npm 版本号是 10.7.0
let npm_ver_cur = (^npm --version);
_ver_mismatch_warning_print "10.7.0" $npm_ver_cur "npm";

# ^echo $"$env.PATH=($env.PATH|str join ':')";
# $env.PATH=/app/nodejs18prj/.node_env_v18.20.3@GNU/Linux/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

##  npm设置国内镜像
# npm config set registry $NpmMirrorTaobaoOld   #淘宝旧地址，已废弃
^npm config -g set registry $pcf.NpmMirror  #淘宝新地址
#npm config -g get registry

^corepack enable
^corepack prepare yarn  --activate
^yarn set version 4.7.0 #stable; # 此命令  ~目录下建立了无用文件package.json
^rm -fv $"($env.HOME)/package.json" #, 因此删除之

#全局安装yarn
# Npm install yarn # 局部安装会写入package.json(要检测该文件是否存在,麻烦), 因此不局部安装
# ^npm install -g yarn #J
# ^yarn --version #1.22.22 #npm安装的yarn是低版本
#如果上一行安装后yarn运行报错, 请删除 yarn的全局目录 C:\Users\z\AppData\Local\Yarn 后 重新执行上一行命令


MUt Must_closure {^which yarn ; ^yarn --version} 31  "[Err31], 'Npm install -g yarn' 安装失败(安装后实际无yarn)"

_assert_NodeBin_which_yarn $PrjHome ;


#文件 ~/.yarnrc.yml 必须清理, 否则 可能npm install -g yarn后运行yarn始终报错 Error: Cannot find module '/app6/.yarn/releases/yarn-4.7.0.cjs'

let Yarn = $"($pcf.NodeBin)/yarn";
#Yarn=/app/nodejs18prj/.node_env_v18.20.3@GNU/Linux/bin/yarn
#一旦安装好yarn后,立即安装依赖
do { cd $PrjHome; ^$Yarn install --network-timeout 29000; }
#yarn4.7 无 global bin
^$Yarn global bin | complete | to text
#/app/nodejs18prj/.node_env_v23.10.0@GNU/Linux/bin/yarn global bin 
# Usage Error: The 'yarn global' commands have been removed in 2.x - consider using 'yarn dlx' or a third-party plugin instead

#yarn 4.7 无 --global选项
#Unknown Syntax Error: Unsupported option name ("--global").

# cd $PrjHome #已经在此目录了

^yarn  config | ^grep -i timeout

#希望 yarn 版本号是 4.7.0, 否则打印警告消息
let yarn_ver_cur = (^yarn --version);
_ver_mismatch_warning_print "4.7.0" $yarn_ver_cur "yarn";

#yarn 4.7 : 无选项 --silent

# set -x #nushell没有等效物体
^yarn  config set httpTimeout 49000 #单http请求超时时间设置为49秒  
# yarn config set registry $NpmMirrorTaobaoOld     #淘宝旧地址，已废弃
^yarn  config set npmRegistryServer $pcf.NpmMirror
^yarn  config | grep -A 1  npmRegistryServer   #npmRegistryServer == https://registry.yarnpkg.com : yarn官方原始镜像
^yarn config get npmRegistryServer 

#yarn 4.7 : config list 被 config代替
^yarn  config | head -n 2

#npm、yarn删除代理
^npm config rm proxy
^npm config rm https-proxy
npm config rm http-proxy

^yarn config | grep -i proxy #httpProxy, httpsProxy
^yarn config get httpProxy 
^yarn config get httpsProxy
#yarn 4.7 : config 无 操作delete  

^yarn   add yarn
#/app6/.yarn/bin/yarn
#(废弃:2022停)create-vite-app-cli != (2025热)create-vite
#create-vite-app-cli : https://github.com/vitejs/create-vite-app.git
# https://github.com/vitejs/vite/blob/v6.1.1/packages/create-vite/src/index.ts
# ^yarn     add   create-vite-app-cli # create-vite-app-cli已废弃
# ^yarn     add  create-vite #貌似没安装create-vite
# ^npm install create-vite -g # 不推荐直接安装create-vite, 2025主流方式是 'yarn create vite'安装vite并调用vite/create-vite


# set +x #nushell没有等效物体

#填写.gitignore
let _gitignore_F = $"($PrjHome)/.gitignore"
^rm -f $_gitignore_F
^echo """
node_modules/
dist/
public/build/
.node_env_*/
.idea/
""" | ^tee -a $_gitignore_F

^echo  $"新建项目nodejs环境成功, 项目'($PrjHome)', nodejs环境'($pcf.NodeBin)',  不改动[ package.json,package-lock.json], 已安装全局工具[yarn]. "
^echo $op_flow_txt


} #end_of_func main