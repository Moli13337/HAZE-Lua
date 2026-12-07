require("Model/Boss/BossData/MultiBossActivityData")

MultiBossControl = {}

---@type MultiBossActivityData 联合讨伐数据
local m_activityData = nil;

function MultiBossControl.Init()
    m_activityData = nil;
    for k, v in pairs(ActivityLocalData.tab) do
        if ActivityControl.activityTypeEnum.LIANHETAOFA == v[2] then
            m_activityData = MultiBossActivityData.New(v[1]);
            break;
        end
    end
    MgrNet.RegisterNTF(MID.CLIENT_BOSS_BATTLE_M_SETTLE_NTF, MultiBossControl.OnBossMultiBattleSettleNtf);
    MultiBossControl.SendBossMultiDataReq();
end

function MultiBossControl.GetMultiBossActivityData()
    return m_activityData;
end

function MultiBossControl.GetLevelCount()
    return m_activityData:GetLevelCount();
end

function MultiBossControl.GetBossCount(level)
    return m_activityData:GetBossCount(level);
end

function MultiBossControl.GetBossDetail(level, idx)
    return m_activityData:GetBossDetail(level, idx);
end

function MultiBossControl.ClearChallengeInfo()
    m_activityData:ClearChallengeInfo();
end

function MultiBossControl.AddChallengeInfo(info)
    m_activityData:AddChallengeInfo(info);
end

function MultiBossControl.GetCurLevel()
    return m_activityData:GetCurLevel();
end

function MultiBossControl.AddChallengeInfo(info)
    m_activityData:AddChallengeInfo(info);
end

function MultiBossControl.GetUsedDriver()
    return m_activityData:GetUsedDriver();
end

function MultiBossControl.GetBossIdx()
    return m_activityData:GetBossIdx();
end

function MultiBossControl.GetCurBossDetail(level)
    return m_activityData:GetCurBossDetail(level);
end

function MultiBossControl.ClearTestChallengeInfo()
    m_activityData:ClearTestChallengeInfo();
end

function MultiBossControl.AddTestChallengeInfo(info)
    m_activityData:AddTestChallengeInfo(info);
end

function MultiBossControl.GetTestUsedDriver()
    return m_activityData:GetTestUsedDriver();
end

function MultiBossControl.GetTestBossIdx()
    return m_activityData:GetTestBossIdx();
end

function MultiBossControl:GetCurTestBossDetail(level)
    return m_activityData:GetCurTestBossDetail(level);
end

local m_continueFlag = false;
function MultiBossControl.SetContinueFlag()
    m_continueFlag = true;
end

function MultiBossControl.ClearContinueFlag()
    m_continueFlag = false;
end

function MultiBossControl.GetContinueFlag()
    return m_continueFlag;
end

-- data proto

function MultiBossControl.SendBossMultiDataReq(callback)
    if nil == m_activityData or not Global.isMiddleTime(m_activityData.beginTime, m_activityData.endTime) then
        print("活动未开启");
        return;
    end
    local req = assert(pb.encode('PBClient.ClientEventBossMultipleDataREQ',  {
        activityID = m_activityData.activityID,
    }));
    MgrNet.SendReq(MID.CLIENT_BOSS_DATA_M_REQ, req, 0, nil, MultiBossControl.OnBossMultiDataAck,function(...)
        MultiBossControl.OnBossMultiDataNtf(...)
        if callback then
            callback();
        end
    end)
end

function MultiBossControl.OnBossMultiDataAck(buffer)
    local ack = assert(pb.decode('PBClient.ClientBossMultipleDataACK', buffer));
    if ack.errNo == 626 then
        local errorStr = MgrLanguageData.GetLanguageByKey("ui_qita_text115");
        MgrUI.Pop(UID.PopTip_UI, {errorStr, 1}, true);
    elseif ack.errNo ~= 0 then
        local errorStr = MgrLanguageData.GetLanguageByKey("fightvideoviewmodel_tips2") .. ack.errNo;
        MgrUI.Pop(UID.PopTip_UI,{errorStr, 1},true);
    end
end

function MultiBossControl.OnBossMultiDataNtf(buffer)
    local ntf = assert(pb.decode('PBClient.ClientBossMultipleDataNTF', buffer));
    local data = ActivityControl.GetCurActivityByID(ntf.activityID);
    if data ~= nil then
        data:PushMultiBossData(ntf);
        StormViewModel.CurStormBossId = ntf.activityID;
        StormViewModel.CurStormAnaBossId = ntf.activityID;
    else
        print("未找到boss,activityID:".. ntf.activityID)
    end
    m_activityData:ClearChallengeInfo();
    m_activityData:ClearTestChallengeInfo();
    MultiBossControl.AniBossScore1 = 0;
    MultiBossControl.AniBossScore2 = 0;
    m_activityData:AddChallengeInfo(ntf.challengeInfo);
    if ntf.goods ~= nil and ntf.goods ~= {} then
        BattleViewModel.LHTFReward = ntf.goods
        ItemControl.PushGroupItemData(ntf.goods,ItemControl.PushEnum.add)
    end
    StormViewModel.SelfRankInfo = {
        score = ntf.score,
        rank = ntf.nowRank,
        nike = PlayerControl.GetPlayerData().nickname,
        head = PlayerControl.GetPlayerData().headUrl,
        headFrame = PlayerControl.GetPlayerData().headFrame,
        level = PlayerControl.GetPlayerData().level,
        count = ntf.count,
        title = PlayerControl.GetPlayerData().title,
        id = PlayerControl.GetPlayerData().UID,
        todayScore = ntf.todayScore,
        maxScores = ntf.maxScores,
        totalScore = ntf.totalScore
    }
end

-- rank proto

function MultiBossControl.SendBossMultiRankReq(page, callback)
    local req = assert(pb.encode('PBClient.ClientBossMultipleRankEventREQ', {
        activityID = m_activityData.activityID,
        pack = page,
    }));
    MgrNet.SendReq(MID.CLIENT_BOSS_RANK_M_REQ, req,0,nil, MultiBossControl.OnBossMultiRankAck,function(buffer, tag)
        MultiBossControl.OnBossMultiRankNtf(buffer);
        if callback ~= nil then
            callback();
        end
    end)
end

function MultiBossControl.OnBossMultiRankAck(buffer)
    local ack = assert(pb.decode('PBClient.ClientBossMultipleRankACK', buffer))
    if ack.errNo ~= 0 then
        local errorStr = MgrLanguageData.GetLanguageByKey("fightvideoviewmodel_tips2").. ack.errNo
        print(errorStr)
    end
end

function MultiBossControl.OnBossMultiRankNtf(buffer)
    local ntf = assert(pb.decode('PBClient.ClientBossMultipleRankNTF',buffer))
    if nil == ntf.rankInfo then
        return;
    end
    local activityData = ActivityControl.GetCurActivityByID(m_activityData.activityID);
    if nil == activityData then
        return;
    end
    for i, v in pairs(ntf.rankInfo) do
        for rank, info in pairs(activityData.rankInfos) do
            if info.id == v.id then
                activityData.rankInfos[rank] = {
                    score = nil,
                    rank = rank,
                    nike = MgrLanguageData.GetLanguageByKey("stormbossdata_tips1"),
                    head = 1,
                    headFrame = 0,
                    level = nil,
                    count = nil,
                    title = "",
                    id = -1,
                }
            end
        end
        ---将数据写入排名
        activityData.rankInfos[v.rank + 1] = v
    end
end

-- battle proto

function MultiBossControl.SendBossMultiBattleReq(closePanelCallBack)
    BattleViewModel.DamageTotal = {};
    local req = assert(pb.encode('PBClient.ClientBossMultipleBattleREQ', {
        teamID = 0,
        key = StormViewModel.CurStormBossId_Monster
    }));
    MgrNet.SendReq(MID.CLIENT_BOSS_BATTLE_M_REQ, req, 0,function() end, MultiBossControl.OnBossMultiBattleAck, function(...)
        if closePanelCallBack then
            closePanelCallBack()
        end
        MultiBossControl.OnBossMultiBattleNtf(...)
    end)
end

function MultiBossControl.OnBossMultiBattleAck(buffer, tag)
    --print("回放ACK")
    local ack = assert(pb.decode('PBClient.ClientBossMultipleBattleACK', buffer))
    if ack.errNo == ServerErrorCode.BossBattle_564 then    --boss已被击杀
        MgrUI.Pop(UID.PopTip_UI,{ MgrLanguageData.GetLanguageByKey("fightvideoviewmodel_tips1").. ack.errNo, 2},true)
        ---还原播放速度
        CJNBattleMgr.SetGameSpeed(1)
        ---显示结算面板
        if MgrUI.GetCurUI().Uid ~= UID.Home_UI then
            BattleManager.ReturnToMainScene(false)
        end
        MgrUI.UnLock("battle_start")
    elseif ack.errNo == ServerErrorCode.BossBattle_508 then
        MgrUI.Pop(UID.PopTip_UI,{ MgrLanguageData.GetLanguageByKey("worldboss_ui_tips8").. ack.errNo, 2},true)
        MgrUI.UnLock("battle_start")
    else
        if ack.errNo ~= 0 then
            MgrUI.Pop(UID.PopTip_UI,{ MgrLanguageData.GetLanguageByKey("servererror_tips9").."ID：".. ack.errNo, 2},true)
            MgrUI.UnLock("battle_start")
        end
    end
end

function MultiBossControl.OnBossMultiBattleNtf(buffer, tag)
    local ntf = assert(pb.decode('PBClient.ClientBossMultipleBattleNTF', buffer))
    BattleViewModel.GeneVideo(ntf.video)
    ---刷新地板
    CJNBattleMgr.Instance:SetAllFloorHid()
    BattleViewModel.isLeftWin = true
    BattleViewModel.RoundCount=0 --轮数下标
    BattleViewModel.TurnCount=0 --回合数下标
    print("------------------正式开始战斗---------")
    BattleViewModel.StartPlayVideo()
end

-- settle proto

function MultiBossControl.OnBossMultiBattleSettleNtf(buffer, tag)
    local ntf = assert(pb.decode('PBClient.ClientBossMultipleSettleNTF', buffer));    
    local activityData = ActivityControl.GetCurActivityByID(StormViewModel.CurStormBossId);
    activityData.worldBossScore = ntf.worldBossScore;
    activityData.totalScore = ntf.totalScore;
    activityData.count = ntf.count;
    activityData.maxScore = ntf.maxScore;
    TaskControl.ChangeStatistics(ntf.day, ntf.week, ntf.month, ntf.glory);
    BattleViewModel.LHTFReward = {};
    activityData.LHTFGoods = ntf.goods;
    ---更新物品奖励
    ItemControl.PushGroupItemData(ntf.goods,ItemControl.PushEnum.add);
end

-- battle test proto

function MultiBossControl.SendBossMultiBattleTextReq(closePanelCallBack)
    BattleViewModel.DamageTotal = {}
    local req = assert(pb.encode('PBClient.ClientBossMultipleBattleTextREQ', {
        teamID = 0,
        bossID = StormViewModel.CurStormAnaBossId_Monster
    }))
    MgrNet.SendReq(MID.CLIENT_BOSS_BATTLE_TEXT_M_REQ, req, 0, function() end, MultiBossControl.OnBossMultiBattleTextAck,function(...)
        if closePanelCallBack then
            closePanelCallBack()
        end
        MultiBossControl.OnBossMultiBattleTextNtf(...)
    end)
end

function MultiBossControl.OnBossMultiBattleTextAck(buffer, tag)
    local ack = assert(pb.decode('PBClient.ClientBossMultipleBattleTextACK', buffer))
    if ack.errNo == ServerErrorCode.BossBattleText_564 then    --Boss已被击杀
        MgrUI.UnLock("battle_start")
        MgrUI.Pop(UID.PopTip_UI,{ MgrLanguageData.GetLanguageByKey("fightvideoviewmodel_tips1").. ack.errNo, 2},true)
        ---还原播放速度
        CJNBattleMgr.SetGameSpeed(1)
        ---显示结算面板
        if MgrUI.GetCurUI().Uid ~= UID.Home_UI then
            BattleManager.ReturnToMainScene(false)
        end
    else
        MgrUI.UnLock("battle_start")
        --MgrUI.Pop(UID.PopTip_UI,{"错误ID："..tab.errNo,2},true)
    end
end

function MultiBossControl.OnBossMultiBattleTextNtf(buffer, tag)
    local ntf = assert(pb.decode('PBClient.ClientBossMultipleBattleTextNTF',buffer))
    BattleViewModel.GeneVideo(ntf.video)
    if 1 == MultiBossControl.GetTestBossIdx() then
        MultiBossControl.AniBossScore1 = ntf.score;
    else
        MultiBossControl.AniBossScore2 = ntf.score;
    end
    BattleViewModel.isLeftWin = true
    BattleViewModel.RoundCount=0 --轮数下标
    BattleViewModel.TurnCount=0 --回合数下标
    print("------------------正式开始战斗---------")
    BattleViewModel.StartPlayVideo()
end

return MultiBossControl;