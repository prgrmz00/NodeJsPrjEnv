#!/usr/bin/nushell

#[使用] 
#  参考 /prj/script/NodeJsPrjEnv/unit_test/PrjCfg_test.nu

use /prj/script/NodeJsPrjEnv/base/ExitOk.nu MUt

#nu-0.102.0-x86_64 不支持类型别名, 只能重复出现类型
#type PrjCfgType = record

def prjCfgFilePath [PrjHome: string ] {
let cfgFP: string  = $"($PrjHome)/PrjCfg.toml";
return $cfgFP;
}

def _writePrjCfg [PrjHome: string, prjCfg_new: record ] {
let cfgFP: string  = (prjCfgFilePath $PrjHome);
$prjCfg_new | to toml | save --force $cfgFP;
}

def delPrjCfg [PrjHome: string ] {
  let cfgFP: string  = (prjCfgFilePath $PrjHome);
  ^rm -fv $cfgFP;
}

def saveReadPrjCfg [PrjHome: string, prjCfg_new: record ] {
  savePrjCfg $PrjHome $prjCfg_new
  return (readPrjCfg $PrjHome)
}

def savePrjCfg [PrjHome: string, prjCfg_new: record ] {
let cfgFP: string  = (prjCfgFilePath $PrjHome);
#若配置文件不存在,则直接写入即可
if (^test -f $cfgFP | MUt ExitBad) {
  _writePrjCfg $PrjHome $prjCfg_new;
  return;
}
#若配置文件存在,则合并二者 后写入即可
let prjCfg_merged = (_mergePrjCfg $PrjHome $prjCfg_new);
_writePrjCfg $PrjHome $prjCfg_merged;
}

def readPrjCfg [PrjHome: string] {
  let cfgFP: string  = (prjCfgFilePath $PrjHome);
  let pcf: record  = (cat $cfgFP | from toml );
  return $pcf;
}

def _mergePrjCfg [PrjHome: string, prjCfg_new: record] {
let prjCfg_prev: record  = (readPrjCfg $PrjHome);

let colNmLs_prev = ($prjCfg_prev | columns);
let colNmLs_new = ($prjCfg_new | columns);

let colNmLs = $colNmLs_prev | append $colNmLs_new;

mut merged: record = {};
for fld in $colNmLs {
let  isFld_prev = ($fld in $colNmLs_prev);
let  isFld_new = ($fld in $colNmLs_new);


let fv_prev = ($prjCfg_prev | get --ignore-errors $fld);
let fv_new = ($prjCfg_new | get --ignore-errors $fld);

#插入 新加字段
if (not $isFld_prev) and $isFld_new  {  $merged = ($merged | upsert $fld  $fv_new);   continue; }

#插入 未指出字段
if $isFld_prev and (not $isFld_new) {  $merged = ($merged | upsert $fld  $fv_prev);  continue; }

#覆盖 差异字段
if $isFld_prev and   $isFld_new {   $merged = ($merged | upsert $fld  $fv_new);  continue; }

}

return $merged;
}