
#!/usr/bin/nushell

#【描述】  断言 which xxx==$Xxx
#[使用]
#source /prj/script/NodeJsPrjEnv/_assert_NodeBin_which.nu
#_assert_NodeBin_which_node_npm
#_assert_NodeBin_which_yarn

source /prj/script/NodeJsPrjEnv/PrjCfg.nu
use /prj/script/NodeJsPrjEnv/base/Must.nu MUt



def _assert_NodeBin_which_node_npm [ PrjHome: string ] {
  let pcf: record = (readPrjCfg $PrjHome);


let Node = $"($pcf.NodeBin)/node";
let Npm = $"($pcf.NodeBin)/npm";

^echo $"Node=($Node), Npm=($Npm),   $env.PATH=($env.PATH)"; 

let whichNode: string = (^which node|to text);
let errMsg142 = $"which node不为Node . whichNode=($whichNode), Node=($Node)";
MUt Must_true ( $whichNode == $Node ) 142 $errMsg142;

let whichNpm: string = (^which npm|to text);
let errMsg143 = $"which npm不为Npm . whichNpm=($whichNpm), Npm=($Npm)";
MUt Must_true ( $whichNpm == $Npm ) 143 $errMsg143;


}

def _assert_NodeBin_which_yarn [ PrjHome: string ] {
  let pcf: record = (readPrjCfg $PrjHome);


let Yarn = $"($pcf.NodeBin)/yarn";



let whichYarn: string = (^which yarn|to text);
^echo $"  Yarn=($Yarn),whichYarn=($whichYarn), $env.PATH=($env.PATH)";
let errMsg145 = $"which yarn不为Yarn . whichYarn=($whichYarn), Yarn=($Yarn)";
MUt Must_true ( $whichYarn == $Yarn ) 145 $errMsg145;

}
