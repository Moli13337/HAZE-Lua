-- Code Auto Create Begin
local M = Class('Activity_SummerUnite', UIItemBase)
function M:ctor()
    M.super.ctor(self)
    self.PathPrefab = 'ABOriginal/UI/Prefab/Template/Activity_SummerUnite.prefab'
    -- 没有使用组建缓存列表
    self.CC = {
        -- Image 列表
        {'Activity_SummerUnite','/',2},{'Bg','Bg',2},{'ImgHalfAnni','Bg/HalfAnni/ImgHalfAnni',2},{'BtnHalfAnni','Bg/HalfAnni/ImgHalfAnni/BtnHalfAnni',2},{'Half_RedDotIcon','Bg/HalfAnni/ImgHalfAnni/BtnHalfAnni/Half_RedDotIcon',2},{'EventTime','Bg/HalfAnni/ImgHalfAnni/EventTime',2},{'ImgLock','Bg/HalfAnni/ImgLock',2},{'ImgSummer','Bg/Summer/ImgSummer',2},{'BtnSummer','Bg/Summer/ImgSummer/BtnSummer',2},{'Summer_RedDotIcon','Bg/Summer/ImgSummer/BtnSummer/Summer_RedDotIcon',2},{'EventTime01','Bg/Summer/ImgSummer/EventTime',2},{'ImgLock01','Bg/Summer/ImgLock',2},
        -- UITemplate 列表
        {'Activity_SummerUnite01','/',10},
        -- TextMeshProUGUI 列表
        {'TextTimeTip','Bg/HalfAnni/ImgHalfAnni/EventTime/TextTimeTip',20},{'TextTimeHalf','Bg/HalfAnni/ImgHalfAnni/EventTime/TextTimeHalf',20},{'TextRemainHalf','Bg/HalfAnni/ImgHalfAnni/EventTime/TextRemainHalf',20},{'TextTimeTip01','Bg/Summer/ImgSummer/EventTime/TextTimeTip',20},{'TextTimeSummer','Bg/Summer/ImgSummer/EventTime/TextTimeSummer',20},{'TextRemainSummer','Bg/Summer/ImgSummer/EventTime/TextRemainSummer',20},
    }
end
-- Code Auto Create End
function M:OnInit()
    UIEvent.LuaClick(self.BtnSummer().gameObject, Handle(self,function()
        MgrLink.LinkStart("tz_summer_zjm_01");
    end));
    UIEvent.LuaClick(self.BtnHalfAnni().gameObject, Handle(self,function()
        HalfAnniControl.OpenHome();
    end));
end
function M:OnUpdateUI(pData)
    self:RefreshSummer();
    self:RefreshHalfAnni();
end
function M:RefreshSummer()
    ---该活动在表中只会存在一个
    local tData = SummerControl.GetSummerData()
    -----底图更换
    --if tData.resource ~= "0" then
    --    MgrRes.LoadSprite(self.Activity_Plot(),"Activity/"..tData.resource)
    --end
    if not Global.isMiddleTime(tData.beginTime, tData.endTime) then
        self.ImgLock01().gameObject:SetActive(true);
        return;
    end
    self.ImgLock01().gameObject:SetActive(false);
    ---活动时间
    local tEndTime = string.split(tData.endTime,'-')
    local beginTime = string.split(tData.beginTime,'-')
    local _time = beginTime[1].."/"..beginTime[2].."/"..beginTime[3].." "..beginTime[4]..":"..beginTime[5].."~"..
            tEndTime[1].."/"..tEndTime[2].."/"..tEndTime[3].." "..tEndTime[4]..":"..tEndTime[5]
    self.TextTimeSummer().text = _time
    ---剩余天数
    local remainTime = SummerControl.GetEndTime() - 1
    if remainTime / (3600*24) >= 1 then
        ---剩余天数
        self.TextRemainSummer().text = MgrLanguageData.GetLanguageByKey("eventraid_ui_surplus").." "..math.modf(remainTime/(3600*24)).." </color>"..MgrLanguageData.GetLanguageByKey("dailysign_ui_sky")
    else
        ---剩余小时数
        local hour = math.floor(remainTime / 3600) < 1 and 1 or math.floor(remainTime / 3600)
        self.TextRemainSummer().text = MgrLanguageData.GetLanguageByKey("eventraid_ui_surplus").." "..hour.." </color>"..MgrLanguageData.GetLanguageByKey("ui_common_hour")
    end
    --红点
    self.Summer_RedDotIcon().gameObject:SetActive(RedDotControl.GetDotData("SummerUnite").State)
end

function M:RefreshHalfAnni()
    ---该活动在表中只会存在一个
    local tData = HalfAnniControl.GetData()
    if not Global.isMiddleTime(tData.beginTime, tData.endTime) then
        self.ImgLock().gameObject:SetActive(true);
        return;
    end
    self.ImgLock().gameObject:SetActive(false);
    -----底图更换
    --if tData.resource ~= "0" then
    --    MgrRes.LoadSprite(self.Activity_HaiYueHuanShuo(),"Activity/"..tData.resource,nil,true)
    --end
    -----按钮更换
    --if tData.icon ~= "0" then
    --    MgrRes.LoadSprite(self.Btn_Enter(),"Activity/"..tData.icon,nil,true)
    --end
    ---活动时间
    local tEndTime = string.split(tData.endTime,'-')
    local tBattleEndTime = string.split(tData.battleEndTime,'-')
    local beginTime = string.split(tData.beginTime,'-')
    ---兌換時間
    --self.Text_Active().text = MgrLanguageData.GetLanguageByKey("ui_juqinghuodong_text2")
    local _time = beginTime[1].."/"..beginTime[2].."/"..beginTime[3].." "..beginTime[4]..":"..beginTime[5].."~"..
            tEndTime[1].."/"..tEndTime[2].."/"..tEndTime[3].." "..tEndTime[4]..":"..tEndTime[5]
    self.TextTimeHalf().text = _time

    local serverTime = MgrNet.GetServerTime()
    local tEndTime = Global.GetTimeByStr(tData.endTime)
    local remainTime = tEndTime - serverTime - 1
    if remainTime / (3600*24) >= 1 then
        ---剩余天数
        self.TextRemainHalf().text = MgrLanguageData.GetLanguageByKey("eventraid_ui_surplus").." "..math.modf(remainTime/(3600*24)).." </color>"..MgrLanguageData.GetLanguageByKey("dailysign_ui_sky")
    else
        ---剩余小时数
        local hour = math.floor(remainTime / 3600) < 1 and 1 or math.floor(remainTime / 3600)
        self.TextRemainHalf().text = MgrLanguageData.GetLanguageByKey("eventraid_ui_surplus").." "..hour.." </color>"..MgrLanguageData.GetLanguageByKey("ui_common_hour")
    end
    --红点
    self.Half_RedDotIcon().gameObject:SetActive(RedDotControl.GetDotData("HalfAnniversary").State)
end
return M