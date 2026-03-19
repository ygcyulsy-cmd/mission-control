#!/bin/bash
# OA自动登录脚本

# 等待系统完全启动
sleep 5

# 打开OA登录页面
open -a "Google Chrome" "http://oa.bhjt.cn:8019/seeyon/main.do?method=index"

# 等待更长时间让Chrome启动和页面加载
sleep 6

# 用AppleScript模拟键盘输入和操作
osascript << 'EOF'
tell application "Google Chrome"
    activate
    delay 5
    if (count of windows) > 0 then
        tell active tab of window 1
            execute javascript "document.querySelector('input[type=text]').focus();"
        end tell
    end if
end tell
delay 1
tell application "System Events"
    keystroke "yanggc"
    delay 0.5
    keystroke tab
    delay 0.5
    keystroke "yangguichen129!"
    delay 0.5
    keystroke return
end tell
EOF
