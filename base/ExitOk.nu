#!/usr/bin/nushell

#[描述] nushell判断外部命令是否正常退出
#[使用举例]
#1.#use /prj/script/base/exit_code/ExitOk.nu MUt
#if (^ls | MUt  ExitOk) {^echo "ok"}
#if (^ls | MUt  ExitBad) {^echo "bad"}
#2.#use /prj/script/base/exit_code/ExitOk.nu MUt [ExitOk,ExitBad]
#if (^ls |    ExitOk) {^echo "ok"}
#if (^ls |    ExitBad) {^echo "bad"}


export module MUt {

export def ExitOk [] { 
    #此函数的第一个动作complete 将 收到外界的管道输出.从而有调用形式 ^ls | ExitOk
let exit_code: int = (complete | get exit_code);

let ExitCodeOk: int = 0
let isOk: bool = ($exit_code == $ExitCodeOk)
return $isOk
}


export def ExitBad [] { 
let ok: bool =   (ExitOk)
let bad: bool =  (not $ok)  

return $bad
}

} #end_of_module MUt