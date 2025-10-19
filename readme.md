# nodejs env create 

## 1. clone repo
```bash

git clone https://github.com/prgrmz00/NodeJsPrjEnv.git /tmp/

sudo ln -s /tmp/NodeJsPrjEnv /prj/NodeJsPrjEnv
```

## 2. create node env
```bash
mkdir /var/tmp/nodejs18env
/prj/NodeJsPrjEnv/main.nu --PrjHome  /var/tmp/nodejs18env --NodeVer 18.20.3
```

## 3. active node env
```bash
PrjHome=/var/tmp/nodejs18env source /prj/NodeJsPrjEnv/PrjNodeJsEnvActivate.sh 


which yarn # == /var/tmp/nodejs18env/.node_env_v18.20.3@GNU/Linux/bin/yarn
which node # == /var/tmp/nodejs18env/.node_env_v18.20.3@GNU/Linux/bin/node
which npm # == /var/tmp/nodejs18env/.node_env_v18.20.3@GNU/Linux/bin/npm


set +eu

```