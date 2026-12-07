-- Code Auto Create Begin
local M = Class('Cooperation_UI', UIBase)
function M:ctor()
    M.super.ctor(self)
    self.Uid = UID.Cooperation_UI
    self.PathPrefab = 'ABOriginal/Prefab/Form/Form[Cooperation_UI].prefab'
    self.Name = 'Form[Cooperation_UI]'
    self.Layer = UILayerLv.Normal
    self.Depth = 1
    -- 没有使用组建缓存列表
    self.CC = {
        -- Image 列表
        {'Img_bg','Ani/Img_bg',2},{'ReturnBg','Ani/UpperLeftPanel/ReturnBg',2},{'Btn_GoMenu','Ani/UpperLeftPanel/ReturnBg/Btn_GoMenu',2},{'Btn_Back','Ani/UpperLeftPanel/ReturnBg/Btn_Back',2},{'Img_Fenggexian','Ani/UpperLeftPanel/Img_Fenggexian',2},{'Btn_I','Ani/UpperLeftPanel/Btn_I',2},{'Panel_Left','Ani/Panel_Left',2},{'Panel_Right','Ani/Panel_Right',2},{'Img_Liebiaodi','Ani/Panel_Right/paiming/Img_Liebiaodi',2},{'upLine','Ani/Panel_Right/paiming/upLine',2},{'downLine','Ani/Panel_Right/paiming/downLine',2},{'Img_xian','Ani/Panel_Right/paiming/Img_xian',2},{'Btn_reward','Ani/Panel_Right/Btn_reward',2},{'RedDotIcon','Ani/Panel_Right/Btn_reward/RedDotIcon',2},{'Btn_rank','Ani/Panel_Right/Btn_rank',2},{'RedDotIcon01','Ani/Panel_Right/Btn_rank/RedDotIcon',2},{'Btn_Challenge','Ani/Panel_Right/Btn_Challenge',2},{'RewardPop','Ani/RewardPop',2},{'Mask','Ani/RewardPop/Mask',2},{'bg','Ani/RewardPop/bg',2},{'Reward','Ani/RewardPop/bg/Reward',2},{'Img_tiao','Ani/RewardPop/bg/Reward/Img_tiao',2},{'Leijijifen','Ani/RewardPop/Leijijifen',2},{'Content','Ani/RewardPop/RewardScroll/Content',2},{'Btn_Lingqu','Ani/RewardPop/Btn_Lingqu/Btn_Lingqu',2},{'Btn_Lingqu01','Ani/RewardPop/Btn_Lingqu_hui/Btn_Lingqu',2},{'test','test',2},
        -- Text 列表
        {'Text_Reward','Ani/Panel_Right/Btn_reward/Text_Reward',3},{'Txt_rank','Ani/Panel_Right/Btn_rank/Txt_rank',3},{'Txt_challenge','Ani/Panel_Right/Btn_Challenge/Txt_challenge',3},
        -- Button 列表
        {'Btn_Lingqu02','Ani/RewardPop/Btn_Lingqu',4},{'Btn_Lingqu_hui','Ani/RewardPop/Btn_Lingqu_hui',4},
        -- UITemplate 列表
        {'Cooperation1Boss','Ani/Panel_Left/Cooperation1Boss',10},{'Cooperation2Boss','Ani/Panel_Left/Cooperation2Boss',10},{'WorldBossRankOne','Ani/Panel_Right/paiming/WorldBossRankOne',10},{'WorldBossRankItem','Ani/Panel_Right/paiming/WorldRankScroll/WorldBossRankItem',10},{'WBRewardItem1','Ani/RewardPop/RewardScroll/WBRewardItem1',10},
        -- RawImage 列表
        {'WorldRankScroll','Ani/Panel_Right/paiming/WorldRankScroll',15},{'Btn_Lingqu03','Ani/RewardPop/Btn_Lingqu',15},{'Btn_Lingqu_hui01','Ani/RewardPop/Btn_Lingqu_hui',15},
        -- LoopScrollRect 列表
        {'WorldRankScroll01','Ani/Panel_Right/paiming/WorldRankScroll',18},{'RewardScroll','Ani/RewardPop/RewardScroll',18},
        -- TextMeshProUGUI 列表
        {'Text_Title','Ani/UpperLeftPanel/Text_Title',20},{'Text_TitleEn','Ani/UpperLeftPanel/Text_TitleEn',20},{'Text_RankListTips','Ani/Panel_Right/paiming/Text_RankListTips',20},{'Text_Weishangbang','Ani/Panel_Right/paiming/Text_Weishangbang',20},{'Text_RankTips','Ani/Panel_Right/paiming/Text_RankTips',20},{'Text_Reward01','Ani/RewardPop/bg/Reward/Text_Reward',20},{'Text_Leijijifen','Ani/RewardPop/Leijijifen/Text_Leijijifen',20},{'Text_CountDown','Ani/RewardPop/Leijijifen/Text_CountDown',20},{'Text_Lingqu','Ani/RewardPop/Btn_Lingqu/Btn_Lingqu/Text_Lingqu',20},{'Text_Lingqu01','Ani/RewardPop/Btn_Lingqu_hui/Btn_Lingqu/Text_Lingqu',20},
    }
end
-- Code Auto Create End
require("LocalData/JcscorerewardLocalData")
require("LocalData/MultibosspveLocalData")
require("LocalData/MultibosspvecumptrewardLocalData")
require("Core/EventId")

function M:OnInit()
    Event.Clear(EventId.CooperationStartChallenge)
    --RedDotControl.GetDotData("WorldBoss"):SetState(false)--打开过界面就关闭联合讨伐红点
    self.RewardPop().gameObject:SetActive(false)
    --Event.Add(EID.HuoDongPopClose, Handle(self, self.OnClose))
    Event.Add("BackKey", Handle(self, self.OnBackKey))
    Event.Add(EventId.CooperationDoneBattle,Handle(self, self.InitUI))
    UIEvent.LuaClick(self.Btn_Back().gameObject,Handle(self,self.OnBackClick))
    UIEvent.LuaClick(self.Btn_GoMenu().gameObject,function()
        Event.Remove("BackKey", Handle(self, self.OnBackKey))
        MgrUI.GoBackToFirst()
    end)
    UIEvent.LuaClick(self.Btn_I().gameObject,Handle(self,function()
        self:OnClickBtn_I()
    end))
    ---设置本人rankItem
    self.WorldBossRankOne().gameObject:SetActive(false)
    ---注册rank列表所需回调
    self.WorldRankScroll01():SetLuaCellEvent(Handle(self,self.CellItem))
    UIEvent.LuaClick(self.Btn_Challenge().gameObject,Handle(self,function()  
        --开启/放弃 挑战
        local IsStartChallenge = CooperationViewModel.IsStartChallenge()
        if IsStartChallenge then --已经开启挑战就
            MgrUI.Pop(UID.ConfirmPop_UI,{MgrLanguageData.GetLanguageByKey("ui_cooperation_tips3"),function()
                CooperationViewModel.DoubleBossDoneReq()
            end ,nil,2})
        else
            CooperationViewModel.SetStartChallenge(true)
        end
        Event.Go(EventId.CooperationStartChallenge, true)
        self:RefreshChallenge()
    end))
    ---跳转rank
    UIEvent.LuaClick(self.Btn_rank().gameObject,function()
        local nowRank = -1
        local selfRank = CooperationViewModel.GetSelfRank()
        if selfRank ~= nil and selfRank.rank > 0 then
            nowRank = selfRank.rank
        end
        MgrUI.Pop(UID.RankPop_UI,{nowRank},true)
    end)
    ---查看积分奖励
    UIEvent.LuaClick(self.Btn_reward().gameObject,function()
        self:FreshReward()
        self.Text_CountDown().text = CooperationViewModel.Countdown()
        self.RewardPop().gameObject:SetActive(true)
        self.RewardScroll():RefillCells()
    end)
    UIEvent.LuaClick(self.Mask().gameObject,function()
        self.RewardPop().gameObject:SetActive(false)
    end)
    UIEvent.LuaClick(self.Btn_Lingqu().gameObject,function()
        CooperationViewModel.DoubleBossClaimRewardsReq(function()
            self:FreshReward()
            self:RewardRedDot()
        end)
    end)
    
    CooperationViewModel.DoubleBossRankReq(function() 
        self:ReloadRankView(true)  
    end)
end

---框架方法，外部调用此界面SetData，OnUpdateUI就会调用
function M:OnUpdateUI()
    self.activityId = 0
    StormViewModel.CurCoopActivityId = CooperationViewModel.GetActId()
    ---播放bgm --应该会换bgm
    MgrSound.PlayBGM(SteamLocalData.tab[113020][2],0.2)
    ---初始化界面通用属性
    --刷新界面，参考联合讨伐的self:UpdateCommon()
    self:RewardRedDot()

    self:InitUI()
end

--初始化部分UI
function M:InitUI()
    self:RefreshChallenge()
    
    local coop1Data,coop2Data = CooperationControl.GetCooperationData()
    self.Cooperation1Boss():SetData({coop1Data})
    self.Cooperation2Boss():SetData({coop2Data})
end

--function M:OnClose()
--    Event.Remove(CooperationDoneBattle,Handle(self, self.InitUI))
--end

---排名滑块刷新
function M:ReloadRankView(isOnce)
    ---刷新滑块
    local scroll = self.WorldRankScroll01()
    self.pointList = CooperationViewModel.GetRankList()

    if self.pointList ~= nil then
        scroll.totalCount = #self.pointList
    end
    if isOnce then
        ---首次全刷新,若玩家有排名则刷新到玩家位置
        scroll:RefillCells()
    else
        ---之后不变位置刷新
        scroll:RefreshCells()
    end
    ---自己的世界Boss排名
    local selfData = CooperationViewModel.GetSelfRank()
    local haveSelfRank = selfData ~= nil
    self.WorldBossRankOne().gameObject:SetActive(haveSelfRank)
    if haveSelfRank then
        self.WorldBossRankOne():SetData({selfData,self})
    end
end

function M:OnBackKey()
    if self.RewardPop().gameObject.activeSelf then
        self.RewardPop().gameObject:SetActive(false)
        return
    end
    if not MgrUI.IsPopOpenOutSelf(self.Uid.Name) then --没有pop打开
        self:OnBackClick()
    end
end

---返回按钮
function M:OnBackClick()
    if not MgrUI.IsPopOpen() and MgrUI.IsShow(self.Uid) then
        Event.Remove("BackKey", Handle(self, self.OnBackKey))
        MgrUI.GoBack()
    end
end

---rank列表所需回调，刷新item数据
function M:CellItem(trans,idx)
    ---刷新item
    if self.pointList ~= nil then
        trans:GetComponent("UITemplate"):SetData({self.pointList[idx],self})
    end
end

---rank列表所需回调，刷新item数据
function M:OnClickBtn_I()
    HelpViewModel.Go(117)
end

--积分奖励相关
function M:FreshReward()
    if CooperationViewModel.BossShowPanelData ~= nil then
        self.Text_Leijijifen().text = MgrLanguageData.GetLanguageByKey("ui_shejiao_text82") .." : ".. CooperationViewModel.BossShowPanelData.rewardsScore
    end
    --self.rewardList = MultibosspvecumptrewardLocalData.tab
    self:InitRewardScroll()
    self.rewardList = CooperationViewModel.GetScoreReward()
    self.curScore = CooperationViewModel.BossShowPanelData.rewardsScore
    ---奖励领完加个灰按钮
    self:ButtonOnAndOff()
    self.RewardScroll().totalCount = #self.rewardList
    self.RewardScroll():RefillCells()
end

function M:ButtonOnAndOff()
    local canReward = CooperationViewModel.CheckReward()
    self.Btn_Lingqu().gameObject:SetActive(canReward)
    self.Btn_Lingqu_hui().gameObject:SetActive(not canReward)
end

function M:InitRewardScroll()
    ---注册排名滑块
    self.RewardScroll():SetLuaCellEvent(Handle(self,self.RewardCellItem))
end

function M:RewardCellItem(trans,idx)
    local tClaimedRewards = CooperationViewModel.BossShowPanelData.claimedRewards--已经领过的积分奖励id
    trans:GetComponent("UITemplate"):SetData({self.rewardList[idx],tClaimedRewards[idx] ~= nil,self,self.curScore,2})
end

function M:RefreshChallenge()
    local IsInBattleTime = CooperationViewModel.IsInBattleTime()
    local IsStartChallenge = CooperationViewModel.IsStartChallenge()
    local canGiveUp = CooperationViewModel.CanGiveUp()
    
    if IsInBattleTime then
        local tipStr = IsStartChallenge and "ui_cooperation_button5" or "ui_cooperation_button3"
        self.Txt_challenge().text = MgrLanguageData.GetLanguageByKey(tipStr)
        if IsStartChallenge then
            self.Txt_challenge().gameObject:SetActive(canGiveUp)
            MgrRes.LoadSprite(self.Btn_Challenge(),canGiveUp and "Activity/Cooperation/btn3" or "Activity/Cooperation/lock")
            self.Btn_Challenge().raycastTarget = canGiveUp
        else
            self.Txt_challenge().gameObject:SetActive(true)
            MgrRes.LoadSprite(self.Btn_Challenge(),"Activity/Cooperation/btn3")
            self.Btn_Challenge().raycastTarget = true
        end
    else
        MgrRes.LoadSprite(self.Btn_Challenge(),"Activity/Cooperation/lock")
        self.Txt_challenge().gameObject:SetActive(false)
        self.Btn_Challenge().raycastTarget = false
    end
end

function M:RewardRedDot()
    self.RedDotIcon().gameObject:SetActive(CooperationViewModel.CheckReward())
end

return M