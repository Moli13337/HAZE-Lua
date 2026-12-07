-- Code Auto Create Begin
local M = Class('Activity_Cooperation', UIItemBase)
function M:ctor()
    M.super.ctor(self)
    self.PathPrefab = 'ABOriginal/UI/Prefab/Template/Activity_Cooperation.prefab'
    -- 没有使用组建缓存列表
    self.CC = {
        -- Image 列表
        {'bg','bg',2},{'Btn_Cooperation','Btn_Cooperation',2},{'EventTime','EventTime',2},
        -- UITemplate 列表
        {'Activity_Cooperation','/',10},
        -- TextMeshProUGUI 列表
        {'Text_Cooperation','Btn_Cooperation/Text_Cooperation',20},{'Text_Date','EventTime/Text_Date',20},
    }
end
-- Code Auto Create End
function M:OnInit()

    self.CoopData = nil

    UIEvent.LuaClick(self.Btn_Cooperation().gameObject,Handle(self,function ()
        ---判断活动是否还开着
        CooperationControl.GetCooperationData()
        local beginTime,endTime = CooperationControl.GetActTime()
        if not Global.isMiddleTime(beginTime,endTime) then
            MgrUI.Pop(UID.PopTip_UI,{MgrLanguageData.GetLanguageByKey("eventraidcontrol_tips2"),1},true)
            return
        end
        ---跳转到对应界面
        ActivityControl.PageType = ActivityControl.activityTypeEnum.COOPERATION
        HomeViewModel.OpenCooperation(self.activityType)
    end))
end

function M:OnUpdateUI(pData)
    self.activityType = pData[1]
    self.CoopData = CooperationControl.GetCooperationData(self.activityType)
    local beginTime,endTime = CooperationControl.GetActTime()
    local tBegin = string.split(beginTime,"-")
    local tEnd = string.split(endTime,"-")
    local tStr = tBegin[1].."/"..tBegin[2].."/"..tBegin[3].."/"..tBegin[4]..":"..tBegin[5]..":"..tBegin[6].."~"..tEnd[1].."/"..tEnd[2].."/"..tEnd[3].."/"..tEnd[4]..":"..tEnd[5]..":"..tEnd[6]
    self.Text_Date().text = tStr
end

return M