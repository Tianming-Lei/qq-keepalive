# QQ 淇濇椿锛坬q-keepalive锛?
WhaleLife 鐨?QQ 閫氶亾鍋跺皵浼氭帀绾匡紙NapCat / 缃戠粶 / QQ 绔鎺э級銆傛湰鑴氭湰瀹氭湡妫€鏌ユ彃浠剁姸鎬侊紝
鍙戠幇 qq 閫氶亾涓嶆槸 active 灏遍噸杞芥彃浠舵妸閫氶亾鎷夊洖鏉ワ紝閲嶈浇鏃朵細杩炲甫閲嶅惎鎵樼鐨?NapCat銆?
## 涓婃父涓庝緷璧?
涓婃父 WhaleLife 涓诲簱锛歨ttps://github.com/iinukami/whalelife 锛決Q 鎻掍欢锛堝惈鎵樼 NapCat锛夛細https://github.com/iinukami/whalelife-plugin-qq

## 鏂囦欢

| 鏂囦欢 | 浣滅敤 |
|---|---|
| `qq-keepalive.ps1` | 妫€鏌?`/api/status` 鐨?plugins 閲?`qq` 鐘舵€侊紱闈?active 灏?`POST /api/plugin {"id":"qq","action":"reload"}`锛涙棩蹇楀啓 `logs\qq-keepalive.log`锛堝彧璁板紓甯革紝姝ｅ父杞闈欓粯锛?|
| `qq-keepalive-once.vbs` | 璁″垝浠诲姟鍏ュ彛锛堟瘡 5 鍒嗛挓璺戜竴娆?`-Once`锛?|

## 鎬庝箞瑁?
1. 澶嶅埗鍒?`D:\whalelife\`锛?2. 甯搁┗锛歚powershell -NoProfile -ExecutionPolicy Bypass -File D:\whalelife\qq-keepalive.ps1`锛堥粯璁?300 绉掍竴杞級锛?3. 鎴栨敞鍐岃鍒掍换鍔℃瘡 5 鍒嗛挓璺戜竴娆?`-Once`锛堝叆鍙ｇ敤 `qq-keepalive-once.vbs`锛夛紱
4. 涓?whalelife-monitor 鐨勫畧鎶や簰琛ワ細閭ｄ釜绠¤繘绋嬶紝杩欎釜绠￠€氶亾鐘舵€併€?
## 娉ㄦ剰

- 閲嶈浇 qq 鎻掍欢浼氳褰撳墠 QQ 浼氳瘽閲嶅缓锛屾鍦ㄨ繘琛岀殑瀵硅瘽杞涓嶅彈褰卞搷锛?- 鑻ラ绻佽Е鍙?not active"锛屽厛鐪?NapCat 鏃ュ織锛屾槸缃戠粶/椋庢帶灏卞埆鏃犻檺閲嶈浇锛屽姞鎸囨暟閫€閬裤€?
## License

MIT