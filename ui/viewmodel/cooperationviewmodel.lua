require("LocalData/MultibosspvecumptrewardLocalData")
require("LocalData/MultibosspveLocalData")
------------协同作战（新pve）VM------------
CooperationViewModel = {}
---------------------初始化-----------------------
function CooperationViewModel.Init()
    ---获取缓存数据
end

---------------------服务器消息结构------------------------

--#region My Custom Section
--打boss数据
CooperationViewModel.BattleBossData = {
    video = {}, --战斗记录
    scores = {}, --每个boss对应的分数
    maxTotalScore = 0, --最大总分
    topScores = {}, --每个boss对应的分数
    maxTotalRewardsScore = 0  --累计积分奖励点数
}
--界面显示所需数据
CooperationViewModel.BossShowPanelData = {
    topScore = {}, --所有boss历史最高分数
    curScore = {}, --所有boss当前在打的分数
    rewardsScore = 0, --累计积分奖励点数
    claimedRewards = {}  --已经领过的积分奖励id
}
--排行榜数据
CooperationViewModel.BossRankNtf = {
    info = {}, --排名数据
    ownInfo = {}       --自身排名数据
}
--领取周积分奖励数据
CooperationViewModel.BossClaimRewardsNtf = {
    reward = {}, --完成奖励(道具)
    claimRewards = {}, -- 已领取的奖励序号（第1份、第2份、第3份……）
}
--刚打完的战斗数据
CooperationViewModel.BattleData = {}
--#endregion
---------------------服务器消息结构------------------------

---------------------服务器消息------------------------
---开始战斗消息
function CooperationViewModel.DoubleBossReq(bossID, bossType, callback)
    local isAtkType = bossType == 1000 --1000攻坚/2000据守
    local ClientDoubleBossReq = {
        bossID = bossID,
        isAtk = isAtkType,
    }
    --发送
    local bytes = assert(pb.encode('PBClient.ClientDoubleBossReq', ClientDoubleBossReq))
    MgrNet.SendReq(MID.CLIENT_DOUBLE_BOSS_REQ, bytes, 0, nil, function(...)
        CooperationViewModel.DoubleBossACK(...)
    end, function(...)
        CooperationViewModel.DoubleBossNTF(...)
        if callback then
            callback()
        end
    end)
end

function CooperationViewModel.DoubleBossACK(buffer, tag)
    local tab = assert(pb.decode('PBClient.ClientDoubleBossAck', buffer))
    if tab.errNo ~= 0 then
        --MgrUI.Pop(UID.PopTip_UI,{MgrLanguageData.GetLanguageByKey("choosesupportrole_ui_tips2"..tab.errNo),1},true)
    end
end

function CooperationViewModel.DoubleBossNTF(buffer, tag)
    local tab = assert(pb.decode('PBClient.ClientDoubleBossNtf', buffer))
    --message ClientDoubleBossNtf {
    --    required BattleVideos video = 1;          // 战斗记录
    --repeated DoubleBossScore scores = 2;    // 每个boss对应的分数
    --required int64 maxTotalScore = 3;       // 最大总分
    --repeated DoubleBossScore topScores = 4;    // 每个boss对应的分数
    --required int32 maxTotalRewardsScore = 5;   // 累计积分奖励点数
    --}
end

---获取Boss相关消息
function CooperationViewModel.DoubleBossDataReq(callback)
    --发送
    local bytes = assert(pb.encode('PBClient.ClientDoubleBossDataReq', { }))
    MgrNet.SendReq(MID.CLIENT_DOUBLE_BOSS_DATA_REQ, bytes, 0, nil, function(...)
        CooperationViewModel.DoubleBossDataACK(...)
    end, function(...)
        CooperationViewModel.DoubleBossDataNTF(...)
        if callback then
            callback()
        end
    end)
end

function CooperationViewModel.DoubleBossDataACK(buffer, tag)
    local tab = assert(pb.decode('PBClient.ClientDoubleBossDataAck', buffer))
    if tab.errNo ~= 0 then
        --MgrUI.Pop(UID.PopTip_UI,{MgrLanguageData.GetLanguageByKey("choosesupportrole_ui_tips2"..tab.errNo),1},true)
    end
end

function CooperationViewModel.DoubleBossDataNTF(buffer, tag)
    local tab = assert(pb.decode('PBClient.ClientDoubleBossDataNtf', buffer))
    CooperationViewModel.BossShowPanelData = {
        topScore = tab.topScore, --所有boss历史最高分数
        curScore = tab.curScore, --所有boss当前在打的分数
        rewardsScore = tab.rewardsScore, --累计积分奖励点数
        claimedRewards = tab.claimedRewards ~= nil and tab.claimedRewards or {}  --已经领过的积分奖励id
    }
end

---获取排行榜
function CooperationViewModel.DoubleBossRankReq(callback)
    --发送
    local bytes = assert(pb.encode('PBClient.ClientDoubleBossRankReq', { }))
    MgrNet.SendReq(MID.CLIENT_DOUBLE_BOSS_RANK_REQ, bytes, 0, nil, function(...)
        CooperationViewModel.DoubleBossRankACK(...)
    end, function(...)
        CooperationViewModel.DoubleBossRankNTF(...)
        if callback then
            callback()
        end
    end)
end

function CooperationViewModel.DoubleBossRankACK(buffer, tag)
    local tab = assert(pb.decode('PBClient.ClientDoubleBossRankAck', buffer))
    if tab.errNo ~= 0 then
    end
end

function CooperationViewModel.DoubleBossRankNTF(buffer, tag)
    local tab = assert(pb.decode('PBClient.ClientDoubleBossRankNtf', buffer))
    CooperationViewModel.BossRankNtf = {
        info = tab.info, --排名数据
        ownInfo = tab.ownInfo       --自身排名数据
    }
end

function CooperationViewModel.GetRankList()
    return CooperationViewModel.BossRankNtf.info
end

function CooperationViewModel.GetSelfRank()
    return CooperationViewModel.BossRankNtf.ownInfo
end

---@type CooperationActivityData --当前选中的协同数据（攻坚/据守  外带CooperationControl的活动相关表数据）
CooperationViewModel.curCoopData = nil 

---领取周积分奖励
function CooperationViewModel.DoubleBossClaimRewardsReq(callback)
    --发送
    local bytes = assert(pb.encode('PBClient.ClientDoubleBossClaimRewardsReq', { }))
    MgrNet.SendReq(MID.CLIENT_DOUBLE_BOSS_CLAIM_REWARDS_REQ, bytes, 0, nil, function(...)
        CooperationViewModel.DoubleBossClaimRewardsAck(...)
    end, function(...)
        CooperationViewModel.ClientDoubleBossClaimRewardsNtf(...)
        if callback then
            callback()
        end
    end)
end

function CooperationViewModel.DoubleBossClaimRewardsAck(buffer, tag)
    local tab = assert(pb.decode('PBClient.ClientDoubleBossClaimRewardsAck', buffer))
    if tab.errNo ~= 0 then
    end
end

function CooperationViewModel.ClientDoubleBossClaimRewardsNtf(buffer, tag)
    local tab = assert(pb.decode('PBClient.ClientDoubleBossClaimRewardsNtf', buffer))
    CooperationViewModel.BossClaimRewardsNtf = {
        reward = tab.reward, --完成奖励(道具)
        claimRewards = tab.claimRewards, -- 已领取的奖励序号（第1份、第2份、第3份……）
    }
    CooperationViewModel.BossShowPanelData.claimedRewards = tab.claimRewards
    if tab.reward then
        ---添加任务奖励
        ItemControl.PushGroupItemData(tab.reward,ItemControl.PushEnum.add)
        ---弹出奖励窗口
        MgrUI.Pop(UID.ItemAchievePop_UI,{tab.reward},true)
    end
    Event.Go("ActivityDot")
end

---获取Boss相关消息
function CooperationViewModel.DoubleBossDoneReq(callback)
    --发送
    local bytes = assert(pb.encode('PBClient.ClientDoubleBossDoneReq', { }))
    MgrNet.SendReq(MID.CLIENT_DOUBLE_BOSS_DONE_REQ, bytes, 0, nil, function(...)
        CooperationViewModel.DoubleBossDoneACK(...)
    end, function(...)
        CooperationViewModel.DoubleBossDoneNTF(...)
        if callback then
            callback()
        end
    end)
end

function CooperationViewModel.DoubleBossDoneACK(buffer, tag)
    local tab = assert(pb.decode('PBClient.ClientDoubleBossDoneAck', buffer))
end

function CooperationViewModel.DoubleBossDoneNTF(buffer, tag)
    local tab = assert(pb.decode('PBClient.ClientDoubleBossDoneNtf', buffer))
    CooperationViewModel.BattleData = tab
    CooperationViewModel.BossShowPanelData.curScore = nil
    CooperationViewModel.BossShowPanelData.topScore = tab.topScores
    CooperationViewModel.BossShowPanelData.rewardsScore = tab.maxTotalRewardsScore ~= nil and tab.maxTotalRewardsScore or 0
    CooperationViewModel.SetStartChallenge(false)
    Event.Go(EventId.CooperationDoneBattle)
end

---------------------服务器消息------------------------

---------------------常规方法------------------------

--进入协同作战panel
function CooperationViewModel.JumpCooperationPanel(activityType)
    CooperationControl.GetCooperationData(activityType)
    local coopTable = CooperationControl.GetActTable()
    if coopTable == nil then
        return
    end
    if SysLockControl.CheckSysLock(coopTable[10]) then
        CooperationViewModel.DoubleBossDataReq(function()
            MgrUI.GoHide(UID.Cooperation_UI)
        end)
    else
        MgrUI.Pop(UID.PopTip_UI, { SysLockControl.GetSystemLockTips(coopTable[10]), 1 }, true)
    end
end

--是否在战斗时间内
function CooperationViewModel.IsInBattleTime()
    local actTable = CooperationControl.GetActTable()
    if actTable == nil then
        return false
    end
    local batTimeId = actTable[15]
    local timeTable = TimeControl.GetTimeTable(batTimeId)
    if timeTable == nil then
        return false
    end
    local isMid = Global.isMiddleTime(timeTable.openTime, timeTable.endTime)
    return isMid
end

--判断是否开启挑战
function CooperationViewModel.IsStartChallenge()
    --有当前战斗分数，说明已经开启挑战
    if CooperationViewModel.BossShowPanelData ~= nil and CooperationViewModel.BossShowPanelData.curScore ~= nil then
        local count = 0
        for _ in pairs(CooperationViewModel.BossShowPanelData.curScore) do
            count = count + 1
        end
        if count < CooperationControl.GetBossCount() then --已打boss数量小于boss数量，说明没有打完
            return true
        end
        return false
    end
    local isStart = CooperationViewModel.GetStartChallenge()
    return isStart
end

--设置是否开启挑战
function CooperationViewModel.SetStartChallenge(isStart)
    local startNum = isStart and 1 or 0
    local coopTable = CooperationControl.GetActTable()
    if coopTable == nil then
        return
    end
    local version = coopTable[6]
    UnityEngine.PlayerPrefs.SetInt(PlayerControl.GetPlayerData().UID .. version .. "StartChallenge", startNum)
end

--获取是否开启挑战
function CooperationViewModel.GetStartChallenge()
    local coopTable = CooperationControl.GetActTable()
    if coopTable == nil then
        return false
    end
    local version = coopTable[6]
    local startNum = UnityEngine.PlayerPrefs.GetInt(PlayerControl.GetPlayerData().UID .. version .. "StartChallenge", 0)
    return startNum == 1
end

--是否能放弃
function CooperationViewModel.CanGiveUp()--至少打了1个boss才放弃
    if CooperationViewModel.BossShowPanelData.curScore ~= nil and next(CooperationViewModel.BossShowPanelData.curScore) then --判断其中有任意值
        return true
    else
        return false
    end
end

--设置当前选中的协同数据
function CooperationViewModel.SetCurCoopData(cooperationData)
    CooperationViewModel.curCoopData = cooperationData
end

--获取当前选中的协同数据
function CooperationViewModel.GetCurCoopData()
    return CooperationViewModel.curCoopData
end

--获取当前选中的协同数据 中 具体表数据(其实就是攻坚配置中的三个具体数据)
function CooperationViewModel.GetCurCoopDetailData(index)
    if CooperationViewModel.curCoopData == nil then
        return nil
    end
    if CooperationViewModel.curCoopData.type == 1000 then --攻坚
        return CooperationViewModel.curCoopData.config[index]
    else --据守
        return CooperationViewModel.curCoopData.config[1]
    end
end

--获取当前选中的协同数据 中 具体boss数据(其实就是攻坚配置中的三个具体数据)
function CooperationViewModel.GetCurCoopDetailBossData(index)
    if CooperationViewModel.curCoopData == nil then
        return nil
    end
    if CooperationViewModel.curCoopData.type == 1000 then --攻坚
        return CooperationViewModel.curCoopData.bossData[index]
    else --据守
        return CooperationViewModel.curCoopData.bossData[1]
    end
end

--获取当前选中的协同战斗，是不是攻坚战
function CooperationViewModel.IsCurCoopAtkBoss()
    if CooperationViewModel.curCoopData == nil then
        return true
    end
    return CooperationViewModel.curCoopData.type == 1000 --1000攻坚 2000据守
end

--获取最高总分的那次boss分数
function CooperationViewModel.GetBossTopScoreByBossNum(bossNum)    
    if CooperationViewModel.BossShowPanelData ~= nil and CooperationViewModel.BossShowPanelData.topScore ~= nil then
        for k, v in pairs(CooperationViewModel.BossShowPanelData.topScore) do
            if v.bossUID == bossNum then
                if v.Score == nil then
                    return 0
                end
                return v.Score
            end
        end
    end
    return 0
end

--获取表数据
function CooperationViewModel.GetActId()
    local coopTable = CooperationControl.GetActTable()
    if coopTable == nil then
        return 0
    end
    return coopTable[1]
end

--判断此轮是否打过某boss
function CooperationViewModel.IsPassBoss(bossNum)
    if CooperationViewModel.BossShowPanelData ~= nil and CooperationViewModel.BossShowPanelData.curScore ~= nil then
        for k, v in pairs(CooperationViewModel.BossShowPanelData.curScore) do
            if v.bossUID == bossNum then --有此boss数据就是打过，哪怕是0分也是打过
                return true
            end
        end
    end
    return false
end

function CooperationViewModel.CheckReward()
    local rewardTab = MultibosspvecumptrewardLocalData.tab
    local selfRankInfo = CooperationViewModel.GetSelfRank()
    local curScore = CooperationViewModel.BossShowPanelData.rewardsScore--累计积分奖励点数
    local tClaimedRewards = CooperationViewModel.BossShowPanelData.claimedRewards--已经领过的积分奖励id
    
    local canRewardId = 0 --可领取的最大积分奖励id
    for i,v in ipairs(rewardTab) do--表里有序，可以有序循环
        if curScore >= v.score then
            canRewardId = v.id
        else
            break
        end
    end
    if canRewardId == 0 then
        return false
    end
    if tClaimedRewards[canRewardId] ~= nil then --已经领过
        return false
    end
    return true
end

function CooperationViewModel.GetScoreReward()--获取积分奖励数据
    local rewardTab = MultibosspvecumptrewardLocalData.tab
    local selfRankInfo = CooperationViewModel.GetSelfRank()
    local curScore = CooperationViewModel.BossShowPanelData.rewardsScore--累计积分奖励点数
    --local tClaimedRewards = CooperationViewModel.BossShowPanelData.claimedRewards--已经领过的积分奖励id
    local rewardList = {}
    for i,v in ipairs(rewardTab) do--表里有序，可以有序循环，按分数查出可领取奖励
        rewardList[v.id] = v
    end
    
    return rewardList
end

--保存刚打完的战斗数据
function CooperationViewModel.SetBattleData(batTab)
    CooperationViewModel.BattleData = batTab

    if #batTab.scores >= CooperationControl.GetBossCount() then --已打boss数量 >= boss数量，重置开启战斗
        CooperationViewModel.SetStartChallenge(false)
        CooperationViewModel.BossShowPanelData.curScore = nil
    else
        CooperationViewModel.BossShowPanelData.curScore = batTab.scores
    end
    CooperationViewModel.BossShowPanelData.topScore = batTab.topScores
    CooperationViewModel.BossShowPanelData.rewardsScore = batTab.maxTotalRewardsScore ~= nil and batTab.maxTotalRewardsScore or 0    
end

--判断一个英雄是否被锁（用过）
function CooperationViewModel.IsHeroLock(heroId)
    if CooperationViewModel.BossShowPanelData == nil or CooperationViewModel.BossShowPanelData.curScore == nil or CooperationViewModel.BossShowPanelData.curScore[1] == nil then
        return false
    end
    local lockedHero = CooperationViewModel.BossShowPanelData.curScore[1].lockedHero
    for k, v in pairs(lockedHero) do
        if v == heroId then
            return true
        end
    end
    return false
end

--领取周积分奖励 倒计时
function CooperationViewModel.Countdown()
    local beginTime = CooperationControl.GetActTime()
    local timestamp = Global.GetTimestampByStr(beginTime)
    local table = CooperationControl.GetMultibosspveTable()
    if table == nil then
        return
    end
    local endTime = timestamp + table.cumrewardsrefresh * 60 * 60
    local serverTime = MgrNet.GetServerTime()
    if endTime < serverTime then
        --超过第一周时间，换下一个时间节点
        endTime = endTime + table.cumrewardsrefresh * 60 * 60
    end
    if endTime < serverTime then
        --超过第二周时间，不许玩了
        return ""
    end

    local remainTime = endTime - serverTime
    if remainTime < 0 then
        return ""
    end
    if remainTime / (3600*24) >= 1 then
        ---剩余天数
        return MgrLanguageData.GetLanguageByKey("eventraid_ui_surplus").." "..math.modf(remainTime/(3600*24)).." </color>"..MgrLanguageData.GetLanguageByKey("dailysign_ui_sky")
    elseif remainTime <= 0 then
        --活动结束
        return MgrLanguageData.GetLanguageByKey("assetsscrollitem_tips2")
    else
        ---剩余小时数
        local hour = math.floor(remainTime / 3600) < 1 and 1 or math.floor(remainTime / 3600)
        return MgrLanguageData.GetLanguageByKey("eventraid_ui_surplus").." "..hour.." </color>"..MgrLanguageData.GetLanguageByKey("ui_common_hour")
    end
end

function CooperationViewModel.CheckRedDot()
    local isRedDot = CooperationViewModel.CheckReward()
    
    --- 设置红点
    local dotData = RedDotControl.GetDotData("Cooperation")
    if dotData then
        dotData:SetState(isRedDot)
    else
        Global.LogError("红点数据'Cooperation'不存在")
    end
end

function CooperationViewModel.Clear()
    
end

---------------------常规方法------------------------
return CooperationViewModel