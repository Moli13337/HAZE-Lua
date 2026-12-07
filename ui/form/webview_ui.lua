-- Code Auto Create Begin
local M = Class('WebView_UI', UIBase)
function M:ctor()
    M.super.ctor(self)
    self.Uid = UID.WebView_UI
    self.PathPrefab = 'ABOriginal/Prefab/Form/Form[WebView_UI].prefab'
    self.Name = 'Form[WebView_UI]'
    self.Layer = UILayerLv.Pop
    self.Depth = 1
    -- 没有使用组建缓存列表
    self.CC = {
        -- Image 列表
        {'BlurMask','BlurMask',2},{'Img_Top','Img_Top',2},{'Btn_Close','Btn_Close',2},{'Img_Bg','Img_Bg',2},{'EnterUrl','EnterUrl',2},{'InputUrl','EnterUrl/InputUrl',2},{'Btn_Enter','EnterUrl/Btn_Enter',2},
        -- TextMeshProUGUI 列表
        {'Placeholder','EnterUrl/InputUrl/Text Area/Placeholder',20},{'Text','EnterUrl/InputUrl/Text Area/Text',20},
        -- TMP_InputField 列表
        {'InputUrl01','EnterUrl/InputUrl',21},
    }
end
-- Code Auto Create End
function M:OnInit()
    self.WebObj = self.Img_Bg():GetComponent("WebView")
    UIEvent.LuaClick(self.Btn_Close().gameObject, function ()
        self.WebObj:BtnMgr(8)
        self.WebObj:BtnMgr(3)
        MgrUI.ClosePop(self.Uid)
    end)
end

function M:OnShowFinish()
    local tPlayData = PlayerControl.GetPlayerData()
    local from = {
        "userID="..tPlayData.UID,
        "token="..MgrSdk.sdkUserInfo.token,
        "name="..tPlayData.nickname,
        "area=cn",
        "zone=1",
        "gid=cw",
        "time="..Global.GetCurTime(),
        "sdkAppId="..MgrSdk.GetPackageName()
    }
    UnityEngine.DebugEx.LogError("WebView_url:"..SettingViewModel.GetWebViewUrl().."?"..table.concat(from,'&'))
    self.WebObj:SetUrl(SettingViewModel.GetWebViewUrl().."?"..table.concat(from,'&'))
    local rect = self.Img_Bg().transform
    self.WebObj:SetMargins(rect.offsetMin.x,-rect.offsetMax.y,-rect.offsetMax.x,rect.offsetMin.y)
    self.WebObj:OnInitWeb()
end
return M