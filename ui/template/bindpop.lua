-- Code Auto Create Begin
local M = Class('BindPop', UIItemBase)
function M:ctor()
    M.super.ctor(self)
    self.PathPrefab = 'ABOriginal/UI/Prefab/Template/BindPop.prefab'
    -- 没有使用组建缓存列表
    self.CC = {
        -- Image 列表
        {'BindPop','/',2},{'BlurMask','BlurMask',2},{'wantToBindPanelBg','wantToBindPanelBg',2},{'Input_Emai','wantToBindPanelBg/Input_Emai',2},{'Input_VerificationCode','wantToBindPanelBg/Input_VerificationCode',2},{'Img_CountDown','wantToBindPanelBg/Img_CountDown',2},{'Btn_GetVerificationCode','wantToBindPanelBg/Btn_GetVerificationCode',2},{'Btn_Next','wantToBindPanelBg/Btn_Next',2},{'coverPanel','coverPanel',2},{'line1','coverPanel/lines/line1',2},{'line2','coverPanel/lines/line2',2},{'line3','coverPanel/lines/line3',2},{'line4','coverPanel/lines/line4',2},{'line5','coverPanel/lines/line5',2},{'line6','coverPanel/lines/line6',2},{'line7','coverPanel/lines/line7',2},{'line8','coverPanel/lines/line8',2},{'line9','coverPanel/lines/line9',2},{'Btn_ConfirmCover','coverPanel/Btn_ConfirmCover',2},{'confirmBindInfoPanel','confirmBindInfoPanel',2},{'img_grayBg1','confirmBindInfoPanel/img_grayBg1',2},{'img_grayBg2','confirmBindInfoPanel/img_grayBg2',2},{'lock','confirmBindInfoPanel/lock',2},{'line101','confirmBindInfoPanel/lines/line1',2},{'line201','confirmBindInfoPanel/lines/line2',2},{'line301','confirmBindInfoPanel/lines/line3',2},{'line401','confirmBindInfoPanel/lines/line4',2},{'Btn_ConfirmBindInfo','confirmBindInfoPanel/Btn_ConfirmBindInfo',2},{'confirmPasswordPanel','confirmPasswordPanel',2},{'Input_Password','confirmPasswordPanel/Input_Password',2},{'Btn_ConfirmPassword','confirmPasswordPanel/Btn_ConfirmPassword',2},{'successPanel','successPanel',2},{'Btn_ConfirmSuccess','successPanel/Btn_ConfirmSuccess',2},{'boundAlreadyPanel','boundAlreadyPanel',2},{'Btn_ConfirmAlready','boundAlreadyPanel/Btn_ConfirmAlready',2},
        -- Button 列表
        {'BlurMask01','BlurMask',4},{'Btn_GetVerificationCode01','wantToBindPanelBg/Btn_GetVerificationCode',4},{'Btn_Next01','wantToBindPanelBg/Btn_Next',4},{'Btn_ConfirmCover01','coverPanel/Btn_ConfirmCover',4},{'Btn_ConfirmBindInfo01','confirmBindInfoPanel/Btn_ConfirmBindInfo',4},{'Btn_ConfirmPassword01','confirmPasswordPanel/Btn_ConfirmPassword',4},{'Btn_ConfirmSuccess01','successPanel/Btn_ConfirmSuccess',4},{'Btn_ConfirmAlready01','boundAlreadyPanel/Btn_ConfirmAlready',4},
        -- UITemplate 列表
        {'BindPop01','/',10},
        -- TextMeshProUGUI 列表
        {'Text_Name','wantToBindPanelBg/Text_Name',20},{'Placeholder','wantToBindPanelBg/Input_Emai/Placeholder',20},{'Text','wantToBindPanelBg/Input_Emai/Text',20},{'Placeholder01','wantToBindPanelBg/Input_VerificationCode/Placeholder',20},{'Text01','wantToBindPanelBg/Input_VerificationCode/Text',20},{'Text_CountDown','wantToBindPanelBg/Img_CountDown/Text_CountDown',20},{'Text02','wantToBindPanelBg/Btn_GetVerificationCode/Text',20},{'Text_Duihuan','wantToBindPanelBg/Btn_Next/Text_Duihuan',20},{'Text_BindTip','wantToBindPanelBg/Text_BindTip',20},{'Text_Name01','coverPanel/Text_Name',20},{'Text_phoneNum','coverPanel/titles/Text_phoneNum',20},{'Text_bindInfo','coverPanel/titles/Text_bindInfo',20},{'Text_bindMail','coverPanel/titles/Text_bindMail',20},{'Text_tip1','coverPanel/titles/Text_tip1',20},{'Text_oldInfo','coverPanel/titles/Text_oldInfo',20},{'Text_oldUID','coverPanel/titles/Text_oldUID',20},{'Text_tip2','coverPanel/titles/Text_tip2',20},{'Text_newInfo','coverPanel/titles/Text_newInfo',20},{'Text_newUID','coverPanel/titles/Text_newUID',20},{'Text_phoneNumInput','coverPanel/inputs/Text_phoneNumInput',20},{'Text_bindInfoInput','coverPanel/inputs/Text_bindInfoInput',20},{'Text_bindMailInput','coverPanel/inputs/Text_bindMailInput',20},{'Text_oldInfoInput','coverPanel/inputs/Text_oldInfoInput',20},{'Text_oldUIDInput','coverPanel/inputs/Text_oldUIDInput',20},{'Text_newInfoInput','coverPanel/inputs/Text_newInfoInput',20},{'Text_newUIDInput','coverPanel/inputs/Text_newUIDInput',20},{'Text_Duihuan01','coverPanel/Btn_ConfirmCover/Text_Duihuan',20},{'Text_Name02','confirmBindInfoPanel/Text_Name',20},{'Text_phoneNum01','confirmBindInfoPanel/titles/Text_phoneNum',20},{'Text_oldUID01','confirmBindInfoPanel/titles/Text_oldUID',20},{'Text_bindInfo01','confirmBindInfoPanel/titles/Text_bindInfo',20},{'Text_bindMail01','confirmBindInfoPanel/titles/Text_bindMail',20},{'Text_phoneNumInput01','confirmBindInfoPanel/inputs/Text_phoneNumInput',20},{'Text_oldUIDInput01','confirmBindInfoPanel/inputs/Text_oldUIDInput',20},{'Text_bindInfoInput01','confirmBindInfoPanel/inputs/Text_bindInfoInput',20},{'Text_bindMailInput01','confirmBindInfoPanel/inputs/Text_bindMailInput',20},{'Text_Duihuan02','confirmBindInfoPanel/Btn_ConfirmBindInfo/Text_Duihuan',20},{'Text_BindTip01','confirmBindInfoPanel/Text_BindTip',20},{'Text_Name03','confirmPasswordPanel/Text_Name',20},{'Placeholder02','confirmPasswordPanel/Input_Password/Placeholder',20},{'Text03','confirmPasswordPanel/Input_Password/Text',20},{'Text_Duihuan03','confirmPasswordPanel/Btn_ConfirmPassword/Text_Duihuan',20},{'Text_BindTip02','confirmPasswordPanel/Text_BindTip',20},{'Text_Name04','successPanel/Text_Name',20},{'Text_Duihuan04','successPanel/Btn_ConfirmSuccess/Text_Duihuan',20},{'Text_Name05','boundAlreadyPanel/Text_Name',20},{'Text_Duihuan05','boundAlreadyPanel/Btn_ConfirmAlready/Text_Duihuan',20},
        -- TMP_InputField 列表
        {'Input_Emai01','wantToBindPanelBg/Input_Emai',21},{'Input_VerificationCode01','wantToBindPanelBg/Input_VerificationCode',21},{'Input_Password01','confirmPasswordPanel/Input_Password',21},
    }
end
-- Code Auto Create End
require("LocalData/LanguageerrorLocalData")

local email = ""
local smscode = nil
local password = nil
local maxRemainTime = 70

--第一次初始化 Awake
function M:OnInit()
    --MgrUI.Pop(UID.PopTip_UI,{MgrLanguageData.GetLanguageByKey("mgrlink_tips3"),1},true)

    --self:RefreshTitle()
    
    self.pages = {
        self.wantToBindPanelBg().transform,
        self.confirmBindInfoPanel().transform,
        self.confirmPasswordPanel().transform,
        self.successPanel().transform,
        self.boundAlreadyPanel().transform,
    }

    UIEvent.LuaClick(self:BlurMask01().gameObject,function()
        MgrTimer.Cancel("EmailCode")
        --关闭此pop
        self:ClosePop()
    end)

    --获取验证码 
    UIEvent.LuaClick(self.Btn_GetVerificationCode01().gameObject,function()        
        email = self.Input_Emai01().text--获取邮箱
        if email == "" then
            DebugEx.LogError("——————————————————————邮箱为空")
            MgrUI.Pop(UID.PopTip_UI, { MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_tip6") }, true)
            return
        end

        --获取邮箱验证码
        MgrNet.HttpGetVerificationCode(email, function(info)
            if info.ret == "1" then
                DebugEx.LogError("——————————————————————成功获取邮箱验证码")

                local time = Global:GetCurTime()
                DebugEx.LogError(time)
                DebugEx.LogError("——————————————————————"..time)
                SettingViewModel.SetVerificationCodeTime(time)

                local isExceedTime, remainTime = self:IsExceedCodeTime()
                self:CountDown(isExceedTime, remainTime)
            else
                DebugEx.LogError("——————————————————————邮箱验证码失败  "..info.msg)
            end
        end)
    end)

    --下一步
    UIEvent.LuaClick(self:Btn_Next().gameObject,function()
        smscode = self:Input_VerificationCode01().text
        if smscode == "" then
            DebugEx.LogError("——————————————————————验证码为空")
            MgrUI.Pop(UID.PopTip_UI, { MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_tip5") }, true)
            return
        end

        self:RefreshCurBindInfo()
        --跳到对应page
        self:ChangePage(2)
    end)

    --确认绑定信息
    UIEvent.LuaClick(self.Btn_ConfirmBindInfo().gameObject,function()
        self:ChangePage(3)
    end)

    --确认密码
    UIEvent.LuaClick(self.Btn_ConfirmPassword().gameObject,function()
        password = self.Input_Password01().text
        if password == "" then --密码为空
            DebugEx.LogError("——————————————————————密码为空")
            MgrUI.Pop(UID.PopTip_UI, { MgrLanguageData.GetLanguageByKey("ui_connectaccount_connecting_text5") }, true)
            return
        end

        --绑定邮箱
        MgrNet.HttpGetBind(email, smscode, password,function(info)
            if info.ret == "1" then
                DebugEx.LogError("——————————————————————绑定成功  ")
                self:ChangePage(4)
            else
                DebugEx.LogError("——————————————————————绑定失败  "..info.msg)
                MgrUI.Pop(UID.PopTip_UI,{info.msg},true)
                return
                --确认账号密码 如果密码格式不对，sdk会回msg，直接通用弹窗显示
                --local decode = self:decodeUnicode("\\u53c2\\u6570\\u9519\\u8bef:email\\u53c2\\u6570\\u4e0d\\u80fd\\u4e3a\\u7a7a")
            end
        end)
    end)
    UIEvent.LuaClick(self.Btn_ConfirmSuccess().gameObject,function()
        --绑定成功 关闭此pop
        self:ClosePop()
    end)

    UIEvent.LuaClick(self.Btn_ConfirmAlready().gameObject,function()
        --已绑定 关闭此pop
        self:ClosePop()
    end)
end

function M:OnUpdateUI(pdata)
    self:InitText()
    local data = pdata[1]
    local isBind = data == 1
    local nextPage = 1
    if isBind then --已绑定
        nextPage = 5
    end
    self:ChangePage(nextPage)
    local isExceedTime, remainTime = self:IsExceedCodeTime()
    self:CountDown(isExceedTime, remainTime)
end

function M:ChangePage(index)
    --切换页面 1绑定邮箱/手机 2覆盖信息 3确认绑定信息 4确认账号密码 5绑定成功
    --切换页面 1绑定邮箱 2确认绑定信息 3绑定成功
    for i, page in ipairs(self.pages) do
        page.gameObject:SetActive(i == index)
    end
end

--置空一些text
function M:InitText()
    self:Input_Emai01().text = ""
    self:Input_VerificationCode01().text = ""
    self:Input_Password01().text = ""
end

--关闭此pop
function M:ClosePop()
    self:BindPop().gameObject:SetActive(false)
end

--function M:decodeUnicode(str)
--    return (str:gsub("\\u([0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F])", function(hex)
--        local code = tonumber(hex, 16)
--        if code < 0x80 then
--            return string.char(code)
--        elseif code < 0x800 then
--            return string.char(0xC0 + math.floor(code / 64), 0x80 + (code % 64))
--        else
--            return string.char(0xE0 + math.floor(code / 4096), 0x80 + math.floor((code % 4096) / 64), 0x80 + (code % 64))
--        end
--    end))
--end

--function M:RefreshTitle()
--    isSteam = MgrSdk.CS:GetPlatform() == "-1" -- ANDROID 1,ios 2,-1是editor和其他，
--    
--    --判断平台 刷新Text
--    if isSteam then
--        --self:Text_Name().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connecting_title3")
--        --self:Placeholder().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connecting_text3")
--        --self:Placeholder01().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connecting_text4")
--        --self:Text_Name01().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connecting_title3")
--        --self:Text_phoneNum().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_title1")
--        --self:Text_bindMail().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_title4")
--        --self:Text_tip1().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_tip2")
--        ----self:Text_tip2().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_tip3")
--        --self:Text_phoneNum01().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_title1")
--        --self:Text_bindMail01().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_title4")
--        --self:Text_Name03().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connecting_title4")
--    else
--        self:Text_Name().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connecting_title1")
--        self:Placeholder().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connecting_text1")
--        self:Placeholder01().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connecting_text2")
--        --self:Text_Name01().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connecting_title1")
--        self:Text_phoneNum().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_title1")
--        self:Text_bindMail().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_title3")
--        self:Text_tip1().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_tip1")
--        --self:Text_tip2().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_tip3")
--        self:Text_phoneNum01().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_title1")
--        self:Text_bindMail01().text = MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_title3")
--        self:Text_Name03().text = MgrLanguageData.GetLanguageByKey("")
--    end
--end

--获取邮箱验证码超过70s
function M:IsExceedCodeTime()
    local lastTime = SettingViewModel.GetVerificationCodeTime()
    -- 从未获取过验证码时 GetVerificationCodeTime 默认返回 0，
    -- 此时 curTime - 0 会得到当前服务器时间戳(约17亿)，导致倒计时显示异常，
    -- 直接视为已超时、可重新获取
    if lastTime == nil or lastTime <= 0 then
        return true, 0
    end
    local curTime = Global:GetCurTime()
    DebugEx.LogError("——————————————————————"..lastTime)
    local elapsed = curTime - lastTime
    -- 时钟回拨/服务器时间异常导致 elapsed 为负，按已超时处理，避免倒计时出现负数或超大值
    if elapsed < 0 then
        return true, 0
    end
    local isExceedTime = elapsed > maxRemainTime  --大于70s说明已经倒计时结束
    local remainTime
    if isExceedTime then
        remainTime = 0
    else
        remainTime = maxRemainTime - elapsed
        if remainTime < 0 then remainTime = 0 end
        if remainTime > maxRemainTime then remainTime = maxRemainTime end
    end
    return isExceedTime, remainTime
end

function M:RefreshCurBindInfo()
    --刷新即将绑定信息
    self.Text_oldUIDInput01().text = PlayerControl.GetPlayerData().UID
    self.Text_bindInfoInput01().text = string.format(MgrLanguageData.GetLanguageByKey("ui_connectaccount_connectinginfo_title6"),PlayerControl.GetPlayerData().nickname, PlayerControl.GetPlayerData().level)
    self.Text_bindMailInput01().text = email
end

--倒计时
function M:CountDown(isExceedTime, remainTime)
    self:Text_CountDown().text = remainTime
    self:Btn_GetVerificationCode01().gameObject:SetActive(isExceedTime)
    if isExceedTime == false then
        if remainTime > maxRemainTime then
            remainTime = maxRemainTime
        end
        MgrTimer.AddRepeat("EmailCode",1,function()
            remainTime = remainTime - 1
            if remainTime <= 0 then
                self:Btn_GetVerificationCode01().gameObject:SetActive(true)
                MgrTimer.Cancel("EmailCode")
            else
                self:Text_CountDown().text = remainTime
            end
        end,-1,nil)
    else
        MgrTimer.Cancel("EmailCode")
    end
end
    
return M