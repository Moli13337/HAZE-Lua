local g = require 'Game' --这里入口

-----注册调试工具（不要提交SVN）
if CMgrHot.Instance:IsEditor() then
    --package.cpath = package.cpath .. ';C:/Users/Administrator/AppData/Roaming/JetBrains/Rider2024.3/plugins/EmmyLua/debugger/emmy/windows/x64/?.dll'
    --local dbg = require('emmy_core')
    --dbg.tcpListen('localhost', 9966)

end

g:Start()





