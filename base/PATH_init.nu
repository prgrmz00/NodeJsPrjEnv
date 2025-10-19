#!/usr/bin/nushell

#[使用]
#use /prj/script/base/PATH_init.nu MUt
#$env.PATH  =  (MUt PATH_init_append)
#$env.PATH  =  (MUt PATH_init_append "/app/bin/:/tmp/bin")
#$env.PATH  =  (MUt PATH_init_prepend "/app2/bin/:/tmp/binX")
# 对 _PATH_init 左侧追加L 右侧追加 R
#$env.PATH  =  (MUt PATH_init_LR --L "/prj/cmd-wrap/.venv/bin:LLL" --R "/prj/cmd-wrap/tool_bin/:RRR" )
#use /prj/script/base/PATH_init.nu PATHtxt_init
#$PATHtxt_init

#[备注] 由于nushell函数内部修改 $env.PATH 对外部不起作用, 因此 只能 要求外部对 $env.PATH 赋值

#环境变量PATH初始值
const _PATH_init = "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export const PATHtxt_init: string = $_PATH_init
const pathLs_init: list<string> = ($_PATH_init| split row ":" )  #排除系统自带的node环境的污染
# $env.PATH  |describe  # list<string>


export module MUt {

def _split_txt_by_cln [ myPathLsTxt: string ] { 
let myPathLs: list<string> = ($myPathLsTxt| split row ":" );
return $myPathLs;
}

export def PATH_init_append [myPathLsTxt: string = "" ] {
if $myPathLsTxt == "" { return $pathLs_init;  }
return ($pathLs_init | append (_split_txt_by_cln $myPathLsTxt ) );
}

export def PATH_init_prepend [myPathLsTxt: string = "" ] {
if $myPathLsTxt == "" { return $pathLs_init;  }
return ($pathLs_init | prepend (_split_txt_by_cln $myPathLsTxt ) );
}


export def PATH_init_LR [--L: string = "", --R: string = "" ] {
#1. 左侧增加 L
let pth1: list<string> = (PATH_init_prepend $L );
#2. 右侧增加 R
if $R == "" { return $pth1;  }
let pth2: list<string> = ($pth1 | append (_split_txt_by_cln $R ) );
#3. 返回结果
return $pth2;
}
} #end_of_module MUt