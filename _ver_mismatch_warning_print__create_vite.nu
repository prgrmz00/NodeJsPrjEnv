#!/usr/bin/nushell

def _ver_mismatch_warning_print__create_vite [ PrjHome: string ] {
  let crtViteVer_obj = "6.3.1";
#希望 create-vite 版本号是 6.3.1, 否则打印警告消息
let crtViteD = (^find $PrjHome -name create-vite -type d|head -n 1);
let jsonFp = $"($crtViteD)/package.json";
let crtViteVer = (cat $jsonFp  | from json  | get version);
let warning_msg =  $"(ansi yellow_bold)[警告:版本不匹] crtViteVer=($crtViteVer) (ansi reset) create_vite 预期版本 ($crtViteVer_obj) ";
if $crtViteVer != $crtViteVer_obj { print $warning_msg; }
}