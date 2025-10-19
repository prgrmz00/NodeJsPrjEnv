#!/usr/bin/nushell

#[描述] nushell断言
#[用法举例] 
#1.#  use /prj/script/base/util/Must.nu MUt
#  MUt Must_closure { 1/0 }  -13 "除0异常"
#2.#  use /prj/script/base/util/Must.nu MUt [Must_closure,Must_true,Must_false]
#  Must_closure { /usr/bin/gcc } 14 "异常:命令退出代码非0"
#  Must_closure { /bin/xxxxx } 15 "异常:无此命令"

export module MUt {
use /prj/script/base/exit_code/ExitOk.nu MUt
#提供函数 ExitOk, ExitBad

export def Must_closure [cmd: closure, errCode:int, txt: string ] {
let errMsg = $"断言($errCode):($txt)"
try {
do $cmd
} catch { |err| 
# ^echo "xx====22"; # 此 ^echo 不输出
# echo "xx====55"; # 此 echo 不输出
print $errMsg; # 此 print 正常输出
# $err | describe  #record<msg: string, debug: string, raw: error, rendered: string, json: string, exit_code: int>
# error make {msg: $err.msg, debug: $err.debug, raw: $err.raw, rendered: $err.rendered, json: $err.rendered,  exit_code: $err.exit_code } #此写法 未抛出定制异常
# error make {msg: $errMsg,   raw: $err.raw  } #此写法 未抛出定制异常
$err #抛出原异常
}
}


export def Must_true [trueVal: bool, errCode:int, txt: string ] {
let errMsg = $"断言($errCode):($txt)"
if   not $trueVal  { error make { msg: $errMsg } }
}

export def Must_false [trueVal: bool, errCode:int, txt: string ] {
Must_true (not $trueVal) $errCode $txt
}

} #end_of_module MUt