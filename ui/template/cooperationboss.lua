-- Code Auto Create Begin
local M = Class('CooperationBoss', UIItemBase)
function M:ctor()
    M.super.ctor(self)
    self.PathPrefab = 'ABOriginal/UI/Prefab/Template/CooperationBoss.prefab'
    -- 没有使用组建缓存列表
    self.CC = {
        -- Image 列表
        {'Img_boss','Img_boss',2},{'Btn_checkBoss','Btn_checkBoss',2},{'Img_bossType','Img_bossType',2},{'Btn_prepare','Btn_prepare',2},{'Img_mask','Img_mask',2},
        -- Text 列表
        {'targetTitle','targetTitle',3},{'harmTitle','harmTitle',3},{'Txt_bossName','Txt_bossName',3},{'Txt_harm','Txt_harm',3},{'Txt_type','Txt_type',3},
        -- UITemplate 列表
        {'CooperationBoss','/',10},
    }
end
-- Code Auto Create End
local bossRoleData --这一定要保留，不然两个boss数据会混
--local coopData
require("Core/EventId")
function M:OnInit()
    Event.Add(EventId.CooperationStartChallenge, Handle(self, self.SetPrepareBtn))
    UIEvent.LuaClick(self.Btn_prepare().gameObject, Handle(self, self.OnPrepareClick))
    UIEvent.LuaClick(self.Btn_checkBoss().gameObject, Handle(self, self.OnCheckBossClick))
end

function M:OnClose()
    Event.Remove(EventId.CooperationStartChallenge, Handle(self, self.SetPrepareBtn));
end

---框架方法，外部调用此界面SetData，OnUpdateUI就会调用
function M:OnUpdateUI(pdata)
    self.coopData = pdata[1]
    if self.coopData == nil then
        return
    end
    MgrRes.LoadSprite(self.Img_boss(), "Activity/Cooperation/" .. self.coopData.config[1].bossId)
    self.Txt_bossName().text = self.coopData.config[1].name
    self.Txt_harm().text = CooperationViewModel.GetBossTopScoreByBossNum(self.coopData.bossnum) --显示最高总分的boss伤害
    MgrRes.LoadSprite(self.Img_bossType(), "Activity/Cooperation/" .. (self.coopData.type == 1000 and "btn5" or "btn6"))

    self:RefreshPrepare()
end

---点击准备战斗
function M:OnPrepareClick()
    if self.coopData == nil then
        return
    end
    local beginBatTime,endBatTime = CooperationControl.GetBattleTime()
    if not Global.isMiddleTime(beginBatTime,endBatTime) then
        MgrUI.Pop(UID.PopTip_UI,{MgrLanguageData.GetLanguageByKey("eventraidcontrol_tips2"),1},true)
        return
    end
    local isPassBoss = CooperationViewModel.IsPassBoss(self.coopData.bossnum)
    if isPassBoss then
        MgrUI.Pop(UID.PopTip_UI,{MgrLanguageData.GetLanguageByKey("ui_cooperation_tips"),1},true)
        return
    end
    CooperationViewModel.SetCurCoopData(self.coopData)
    BattleManager.GameMode = BattleManager.GameModeType.Cooperation
    if CooperationViewModel.IsCurCoopAtkBoss() then --选攻坚难度
        MgrUI.Pop(UID.WorldBossAnaPop_UI,{},true)
    else --直接打据守
        StormViewModel.CurPointType = StormViewModel.PointType.cooperation
        StormViewModel.CurCoopBossId_Monster = self.coopData.config[1].bossId
        --BattleManager.CurBossLevel = MultiBossControl.GetCurLevel();
        StormViewModel.CurPointData = self.CurPointData
        --StormViewModel.CurChooseMonthTower = self.CurChooseMonthTower
        MgrBattle.GoFight(MgrBattle.fightType.cooperation,nil,self.coopData.config[1].map)
    end
end

---点击查看boss
function M:OnCheckBossClick()
    bossRoleData = RoleData.New(self.coopData.config[1].bossId)
    MgrUI.Pop(UID.BossXiangqing_UI, { bossRoleData }, true)
end

function M:RefreshPrepare()
    local IsInBattleTime = CooperationViewModel.IsInBattleTime()
    local IsStartChallenge = CooperationViewModel.IsStartChallenge()
    if IsInBattleTime and IsStartChallenge then --在战斗时间且开始挑战
        local btnSp = self.coopData.type == 1000 and "btn1" or "btn2"
        MgrRes.LoadSprite(self.Btn_prepare(), "Activity/Cooperation/" .. btnSp)
        local isPassBoss = CooperationViewModel.IsPassBoss(self.coopData.bossnum)
        self.Img_mask().gameObject:SetActive(isPassBoss)
        if isPassBoss then
            self.Txt_type().text = MgrLanguageData.GetLanguageByKey("ui_cooperation_button_text1") --战斗结束
        else
            self.Txt_type().text = MgrLanguageData.GetLanguageByKey("ui_cooperation_button4") --战斗准备
        end
        --self.Btn_prepare().raycastTarget = not isPassBoss
        self.Btn_prepare().raycastTarget = true
    else
        MgrRes.LoadSprite(self.Btn_prepare(), "Activity/Cooperation/lock")
        self.Txt_type().text = ""
        self.Btn_prepare().raycastTarget = false
        self.Img_mask().gameObject:SetActive(false)
    end
end

function M:SetPrepareBtn()
    self:RefreshPrepare()
end

return M