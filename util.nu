#!/usr/bin/nushell


#[用法举例] 
#  source /prj/script/NodeJsPrjEnv/util.nu && 函数名比如OsCheck、dos2unix_dir、   函数参数
#[功能描述] 提供工具函数 OsCheck, dos2unix_dir,  ,  ; 提供导出变量 powersh

use /prj/script/NodeJsPrjEnv/base/ExitOk.nu MUt


#[用法举例] 
#写法1: let d = OsCheck ;  if ($d.isLinux) {^echo "Linux"}
#写法2: if (OsCheck).isLinux {^echo "Linux"}
#[功能描述] 检查操作系统名, 输出变量 OsName 、   isLinux  、 isLinux_ubuntu
def OsCheck [] {
mut d: record<OsName: string,  isLinux:bool, isLinux_ubuntu:bool > = { }
#OsName: "",  isLinux: false, isLinux_ubuntu: false

$d.OsName = (^uname --operating-system)
$d.isLinux = ($d.OsName == "GNU/Linux")
$d.isLinux_ubuntu = (^cat /etc/issue  | to text --no-newline  | str trim  | str starts-with "Ubuntu 22.04.5 LTS")

return $d
}

#[用法举例] dos2unix_dir /.../NodeJsPrjEnv/
#[功能描述] 将  目录 /.../NodeJsPrjEnv/ 下的 *.sh 、 *.txt 全部调用 dos2unix
def dos2unix_dir [dir: string] {
    #断言目录存在
    let errMsg1 = $"断言8904. dir='($dir)'"
    if   (^test -d $dir | MUt ExitBad ) { error make {msg: $errMsg1} }

    #OsCheck #输出变量 OsName 、  isLinux  、 isLinux_ubuntu
    #是否未安装dos2unix
    let no_dos2unix = (dos2unix --help   | MUt ExitBad)
    #linux(ubuntu)下安装dos2unix
    if $no_dos2unix and (OsCheck).isLinux_ubuntu { sudo apt install -y dos2unix }

    #循环调用dos2unix 执行转换
    ^find $dir -type f '(' -name "*.sh" -o -name "*.txt" ')' | xargs -I@ dos2unix  --quiet  @
}

#nushell中如何 喂给 find 命令 圆括号() 包裹的条件
#^find /app6/ -maxdepth 1 -type f   '('  -name "*.sh" -o -name "*.txt"  ')'




