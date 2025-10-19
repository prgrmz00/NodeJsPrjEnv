


## 1. 新建项目 /app/nodejs18prj , 并在项目目录下新建nodejs-v18.20.3环境
### 1.1 bash下(无tab自动完成提醒):  
`nushell  /prj/script/NodeJsPrjEnv/main.nu    --PrjHome /app/nodejs18prj/ --NodeVer  18.20.3`
### 1.2 nushell下(有tab自动完成提醒):  
```bash
/usr/bin/nushell
source  /prj/script/NodeJsPrjEnv/main.nu
new_NodeJsPrjEnv --两次tab有参数提醒
```


## 2.激活项目环境

### 2.1  nushell下
```shell
/usr/bin/nushell
source /prj/script/NodeJsPrjEnv/PrjNodeJsEnvActivate.nu ;
$env.PATH = (PrjNodeJsEnvActivate  --PrjHome /app/nodejs18prj) ; 
which yarn
#输出: /app/nodejs18prj/.node_env_v18.20.3@GNU/Linux/bin/yarn
```

### 2.2  bash下
```shell
PrjHome=/app/nodejs18prj source /prj/script/NodeJsPrjEnv/PrjNodeJsEnvActivate.sh 
which yarn 
#输出 /app/nvm/versions/node/v18.20.4/bin/yarn

```



