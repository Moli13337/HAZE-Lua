require("LocalData/PaidgoodsLocalData")

MgrSdk = {}
MgrSdk.CS = CMgrSdk.Instance

MgrSdk.platform = {
    Guest = 0,
    Password = 9000,
    Qoo = 10000,
    Apple = 20000,
}

---飞游用户缓存
MgrSdk.flyUserInfo = {
    user_id = "null",
    timestamp = "null",
    cp_sign = "null",
    token = "null",
}

MgrSdk.sdkUserInfo = {
    platform = 0,
    openid = "",
    token = "",
}

MgrSdk.bindkey = "zBdZzcAFA4t"

MgrSdk.isSwitchAccount = false;
MgrSdk.isPopWindow = false

MgrSdk.sid = ""
MgrSdk.extra = ""

function MgrSdk.Init()
    ---初始化sdk管理
    MgrSdk.CS:Init()
    local list = {}
    for i,v in pairs(PaidgoodsLocalData.tab) do
        ---找到价格
        table.insert(list, v[4])
    end
    MgrSdk.CS:InitProduct(list)
end

---获取电池电量0-100
function MgrSdk.GetBattery()
    return MgrSdk.CS:GetBattery()
end

---重启应用
function MgrSdk.ReloadApp()
    MgrSdk.CS:ReloadApp()
end

---退出应用
function MgrSdk.QuitApp()
    MgrSdk.CS:QuitApp()
end

--跳转商店
function MgrSdk.JumpToMarket()
    MgrSdk.CS:JumpToMarket()
end

---是否开启飞游sdk
function MgrSdk.IsFlyFun()
    if CMgrHot.Instance:IsOpenFlyFun() then
        return true
    else
        return false
    end
end

function MgrSdk.IsFlyFunQoo()
    if MgrSdk.CS:IsFlyFunQoo() then
        return true
    else
        return false
    end
end

---飞游判断是否已绑定平台账户
function MgrSdk.FlyFunHasBind(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    -- MgrSdk.CS:FlyFunHasBind(function(request)
    --     ---request == "0"为已绑定
    --     if callback then
    --         callback(request)
    --     end
    -- end)
end

---打开飞游绑定平台
function MgrSdk.FlyFunOpenBind(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:FlyFunOpenBind(function(request)
        if callback then
            ---request == "0"为绑定成功
            callback(request)
        end
    end)
end

---判断飞游是否已开启客服中心
function MgrSdk.FlyFunIsGm(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:FlyFunIsGm(function(request)
        if callback then
            ---request == "0"为已开启
            callback(request)
        end
    end)
end

---跳转到飞游客服中心
function MgrSdk.FlyFunOpenGm()
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:FlyFunOpenGm()
end

---飞游facebook分享链接(链接，标题，内容，回调)
function MgrSdk.FlyFunFBSharingUrl(url,title,content,callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:FlyFunFBSharingUrl(url,title,content,function(request)
        if callback then
            ---request == "0"为分享成功
            callback(request)
        end
    end)
end

---飞游facebook分享快照(链接，标题，内容，回调)
function MgrSdk.FlyFunFBSharingBit(title,callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:FlyFunFBSharingBit(title,function(request)
        if callback then
            ---request == "0"为分享成功
            callback(request)
        end
    end)
end

---飞游Line分享链接
function MgrSdk.FlyFunLineSharingUrl(url,title,content)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:FlyFunLineSharingUrl(url,title,content)
end

---飞游Line分享快照
function MgrSdk.FlyFunLineSharingBit(title)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:FlyFunLineSharingBit(title)
end

---飞游打点
function MgrSdk.FlyFunTrackEvent(adjustEventCode,fireBaseEventName)
    -- if not MgrSdk.IsFlyFun() then
    --     return
    -- end
    -- MgrSdk.CS:FlyFunTrackEvent(adjustEventCode,fireBaseEventName)
end

--删除账号
function MgrSdk.FlyFunDelAcc(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:FlyFunDelAcc(function(request)
        if callback then
            callback(request)
        end
    end)
end

---获取当前平台（与服务器约定协议：1为android，2为ios）
function MgrSdk.GetPlatform()
    local p = MgrSdk.CS:GetPlatform()
    print("当前平台为："..p)
    return p
end

function MgrSdk.BackToLogin()
    MgrNet.IsSocket = false
    MgrNet.CacheMsg = {}
    if MgrUI.CurShowUIName == "Login_UI" then
        return
    end
    MgrUI.UnLock("battle_start")
    MgrUI.UnLock("Novice_LastStep")
    MgrUI.UnLock("OpenMail")
    MgrNet.hasReConnect = false
    MgrNet.IsLogin = false
    MgrNet.CacheMsg = {}
    SysNoticeControl.CloseSysNoticeUI()
    MgrNet.CS:CloseSocket()
    MgrUI.ClosePop(UID.NoviceFrame_UI)
    MgrUI.ClosePop(UID.SummerFrame_UI)
    MgrUI.ClosePop(UID.NewRoleFormation_UI)
    MgrTimer.ResetAll()
    MgrModel.ClearAll()
    HeroControl.ClearSkin()
    MgrSce.SetClearSceneImagePath()
    if MgrSdk.IsBiliBili() then
        MgrSdk.StopBiliHeartBeat()
    end
    MgrSce.Load(MgrSce.Scenes.Home, function ()
        MgrUI.GoFirst(UID.Login_UI)
    end)
end

function MgrSdk.AppleLogin(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:AppleLogin(function(code,request)
        if callback then
            ---code=0登录成功，request为json账户信息
            ---code~=0登录失败，request为error异常信息
            callback(code,request)
        end
    end)
end

function MgrSdk.GoogleLogin(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:GoogleLogin(function(code,request)
        if callback then
            ---code=0登录成功，request为json账户信息
            ---code~=0登录失败，request为error异常信息
            callback(code,request)
        end
    end)
end

function MgrSdk.AccountLogin(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:AccountLogin(function(code,request)
        if callback then
            ---code=0登录成功，request为json账户信息
            ---code~=0登录失败，request为error异常信息
            callback(code,request)
        end
    end)
end

function MgrSdk.GuestLogin(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:GuestLogin(function(code,request)
        if callback then
            ---code=0登录成功，request为json账户信息
            ---code~=0登录失败，request为error异常信息
            callback(code,request)
        end
    end)
end

function MgrSdk.MigrationLogin(id, pwd, callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:MigrationLogin(id, pwd, function(code,request)
        if callback then
            ---code=0登录成功，request为json账户信息
            ---code~=0登录失败，request为error异常信息
            callback(code,request)
        end
    end)
end

function MgrSdk.GoogleBind(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:OpenBindGoogle(function(request)
        if callback then
            ---request == "0"为绑定成功
            callback(request)
        end
    end)
end

function MgrSdk.AppleBind(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:OpenBindApple(function(request)
        if callback then
            ---request == "0"为绑定成功
            callback(request)
        end
    end)
end

function MgrSdk.GetSdkUserAccountType()
    if not MgrSdk.IsFlyFun() then
        return 0
    end
    return MgrSdk.CS:GetSdkUserAccountType()
end

function MgrSdk.IsSetMigrationPassword()
    if not MgrSdk.IsFlyFun() then
        return false
    end
    return MgrSdk.CS:IsSetMigrationPassword()
end

function MgrSdk.GetSdkUserMigrationId()
    if not MgrSdk.IsFlyFun() then
        return ""
    end
    return MgrSdk.CS:GetSdkUserMigrationId()
end

function MgrSdk.SetMigrationPassword(pwd1, pwd2, callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:SetMigrationPassword(pwd1, pwd2, function(request)
        if callback then
            ---request == "0"为绑定成功
            callback(request)
        end
    end)
end

function MgrSdk.GetSdkAccessToken()
    if not MgrSdk.IsFlyFun() then
        return ""
    end
    return MgrSdk.CS:GetSdkAccessToken()
end

function MgrSdk.UpdateRole(roleId, roleName, serverId, serverName)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:UpdateRole(roleId, roleName, serverId, serverName)
end

function MgrSdk.ThirdPartyLogin(tpUserId, tpUserName, callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    ---快速登录 第一个参数，默认为3
    MgrSdk.CS:ThirdPartyLogin("3", tpUserId, tpUserName, function(code,request)
        if callback then
            ---code=0登录成功，request为json账户信息
            ---code~=0登录失败，request为error异常信息
            callback(code,request)
        end
    end)
end

function MgrSdk.GetSdkDeviceUDID()
    if not MgrSdk.IsFlyFun() then
        return ""
    end
    return MgrSdk.CS:GetSdkDeviceUDID()
end

function MgrSdk.OfficialWebLogin(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:OfficialWebLogin(function(code,request)
        if callback then
            ---code=0登录成功，request为json账户信息
            ---code~=0登录失败，request为error异常信息
            callback(code,request)
        end
    end)
end

function MgrSdk.WebAccountLogin(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:WebAccountLogin(function(code,request)
        if callback then
            ---code=0登录成功，request为json账户信息
            ---code~=0登录失败，request为error异常信息
            callback(code,request)
        end
    end)
end

---国服SDK
---SDK登录
function MgrSdk.SDKLogin(callback, failback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:SDKLogin(function(sid,extra)
        if callback then
            MgrSdk.sid = sid
            MgrSdk.extra = extra
            callback(sid,extra)
        end
    end,
    function (ret, msg)
        if failback then
            failback(ret, msg)
        end
    end,
    function ()
        Event.Go("SDKLogout")
    end)
end

function MgrSdk.SDKLoginRsp(json, callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:SDKLoginRsp(json, function(code,request)
        if callback then
            callback(code,request)
        end
    end)
end

---SDK登出
function MgrSdk.SDKLogout(callback, failback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:SDKLogout(function(request)
        if callback then
            callback(request)
        end
    end,
    function (ret, msg)
        if failback then
            failback(ret, msg)
        end
    end)
end

---用户上报(新建账号)
function MgrSdk.UploadCreateRole()
    if not MgrSdk.IsFlyFun() then
        return
    end
    if PlayerControl == nil or ItemControl == nil then
        UnityEngine.DebugEx.LogError("上报用户数据必须在获取服务器推送数据之后")
        return
    end
    ---获取角色
    local player = PlayerControl.GetPlayerData()
    ---获取原初结晶
    local balance = ItemControl.GetItemByIdAndType(100000,1)
    local bCount = balance == nil and 0 or balance.count
    MgrSdk.CS:UploadCreateRole(tostring(player.UID),player.nickname,tostring(player.level),"101","server",tostring(bCount),"unknown")
end

---用户上报(进入游戏时)
function MgrSdk.UploadRoleInfo()
    if not MgrSdk.IsFlyFun() then
        return
    end
    if PlayerControl == nil or ItemControl == nil then
        UnityEngine.DebugEx.LogError("上报用户数据必须在获取服务器推送数据之后")
        return
    end
    ---获取角色
    local player = PlayerControl.GetPlayerData()
    ---获取原初结晶
    local balance = ItemControl.GetItemByIdAndType(100000,1)
    local bCount = balance == nil and 0 or balance.count
    MgrSdk.CS:UploadRoleInfo(tostring(player.UID),player.nickname,tostring(player.level),"101","server",tostring(bCount),"unknown")
end

---用户上报(变更时)
function MgrSdk.UpdateRoleInfo()
    if not MgrSdk.IsFlyFun() then
        return
    end
    if PlayerControl == nil or ItemControl == nil then
        UnityEngine.DebugEx.LogError("上报用户数据必须在获取服务器推送数据之后")
        return
    end
    ---获取用户
    local player = PlayerControl.GetPlayerData()
    ---获取原初结晶
    local balance = ItemControl.GetItemByIdAndType(100000,1)
    local bCount = balance == nil and 0 or balance.count
    MgrSdk.CS:UpdateRoleInfo(tostring(player.UID),player.nickname,tostring(player.level),"101","server",tostring(bCount),"unknown")
end

---SDK绑定手机号
function MgrSdk.SdkShowBindPhone(callback,failback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:SdkShowBindPhone(function(ret)
        if callback then
            callback(ret)
        end
    end, 
    function(ret, msg)
        if failback then
            failback(ret, msg)
        end
    end)
end

--steam注销邮箱账号
function MgrSdk.SdkShowDeleteAccount(callback)
    if not MgrSdk.IsFlyFun() then
        return
    end
    MgrSdk.CS:SdkShowDeleteAccount(function(code,msg)
        if callback then
            callback(code,msg)
        end
    end)
end

---飞游账号支付
---@param roleId string 用户id
---@param roleName string 用户名
---@param roleLevel string 用户等级
---@param serverId string 服务器id
---@param serverName string 服务器名
---@param orderId string 订单号
---@param notifyUrl string 支付回调地址（服务器的）
---@param cpCallInfo string 透传字段
---@param price string 金额（美金）
---@param productId string 商品id
---@param productName string 商品名称
---@param productDesc string 商品简介
---@param callback function 操作回调(request) request == "0"为支付完成
function MgrSdk.SdkPay(roleId,roleName,roleLevel,
                             serverId,serverName,
                            orderId,notifyUrl,cpCallInfo,
                            price,productId,productName,productDesc,
                            callback, failback)
    if not MgrSdk.IsFlyFun() then
        MgrUI.PopHide(UID.ChargeLoading_UI)
        return
    end

    print(string.format("roleId:%s",roleId))
    print(string.format("roleName:%s",roleName))
    print(string.format("roleLevel:%s",roleLevel))
    print(string.format("serverId:%s",serverId))
    print(string.format("serverName:%s",serverName))
    print(string.format("orderId:%s",orderId))
    print(string.format("notifyUrl:%s",notifyUrl))
    print(string.format("cpCallInfo:%s",cpCallInfo))
    print(string.format("price:%s",price))
    print(string.format("productId:%s",productId))
    print(string.format("productName:%s",productName))
    print(string.format("productDesc:%s",productDesc))

    ---获取当前平台
    local platform = MgrSdk.GetPlatform() --cpCallInfo

    MgrSdk.CS:SdkPay(roleId,roleName,roleLevel,
            serverId,serverName,
            orderId,notifyUrl,platform,
            price,productId,productName,productDesc,
            function(code,request)
                if callback then
                    callback(code,request)
                end
                ---订单成功后，通知服务器
                local from = {
                    "userID="..roleId,
                    "orderID="..orderId,
                    "payResult=0",
                    "payResultCommit="..request,
                }
                local login_url = "&url/UpdateOrder"
                MgrNet.HttpPost(string.gsub(login_url,"&url",MgrNet.GetCurPayServer()),table.concat(from,'&'))
            end,
            function(code,request)
                if failback then
                    failback(code,request)
                end
                ---订单成功后，通知服务器
                local from = {
                    "userID="..roleId,
                    "orderID="..orderId,
                    "payResult=1",
                    "payResultCommit="..request,
                }
                local login_url = "&url/UpdateOrder"
                MgrNet.HttpPost(string.gsub(login_url,"&url",MgrNet.GetCurPayServer()),table.concat(from,'&'))
            end)
end

function MgrSdk.GetUserInfo()
    MgrSdk.CS:GetUserInfo()
end

function MgrSdk.GetSDKGameID()
    return MgrSdk.CS:GetSDKGameID()
end

function MgrSdk.GetSDKChannelID()
    return MgrSdk.CS:GetSDKChannelID()
end

function MgrSdk.GetSDKAppID()
    return MgrSdk.CS:GetSDKAppID()
end

function MgrSdk.GetSDKUserID()
    return MgrSdk.CS:GetSDKUserID()
end

function MgrSdk.GetIsRealName()
    return MgrSdk.CS:GetIsRealName()
end

function MgrSdk.StartBiliHeartBeat()
    return MgrSdk.CS:StartBiliHeartBeat()
end

function MgrSdk.StopBiliHeartBeat()
    return MgrSdk.CS:StopBiliHeartBeat()
end

function MgrSdk.IsBiliBili()
    return MgrSdk.CS:IsBiliBili()
end

function MgrSdk.SdkDeleteAccount()
    return MgrSdk.CS:SdkDeleteAccount()
end

function MgrSdk.RequestReview()
    return MgrSdk.CS:RequestReview()
end

function MgrSdk.GetPackageName()
    return MgrSdk.CS:GetPackageName()
end

return MgrSdk