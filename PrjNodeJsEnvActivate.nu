#!/usr/bin/nushell

#[使用]
#nushell  /prj/script/NodeJsPrjEnv/main.nu    --PrjHome /app/nodejs18prj/ --NodeVer  18.20.3
#nushell -c 'source /prj/script/NodeJsPrjEnv/PrjNodeJsEnvActivate.nu ; $env.PATH = (PrjNodeJsEnvActivate  --PrjHome /app/nodejs18prj) ; which yarn'
#输出: /app/nodejs18prj/.node_env_v18.20.3@GNU/Linux/bin/yarn


source /prj/script/NodeJsPrjEnv/PrjCfg.nu

def PrjNodeJsEnvActivate [ --PrjHome: string ] {


let pcf: record = (readPrjCfg $PrjHome)
let prjPATH: list<string> = $pcf.prjPATH;

return $prjPATH;
}
