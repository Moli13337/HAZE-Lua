require("Model/Boss/BossData/MultiBossData")

---@class MultiBossActivityData 多boss活动数据
MultiBossActivityData = Class("MultiBossActivityData")

-------------构造方法-------------
function MultiBossActivityData:ctor(activityID)
    local bossConf = nil;
    for i, v in pairs(JointcrusadeLocalData.tab) do
        if v[2] == activityID then
            bossConf = v;
            break;
        end
    end
    local activityConf = nil;
    for i, v in pairs(ActivityLocalData.tab) do
        if v[1] == activityID then
            activityConf = v;
            break;
        end
    end
    if nil == bossConf or nil == activityConf then
        return;
    end
    self.id = bossConf[1];
    self.activityID = bossConf[2];
    self.type = bossConf[3];
    self.name = bossConf[4];
    self.resource = bossConf[5];
    self.icon = bossConf[6];
    self.plot = bossConf[7];
    local ids = string.split(bossConf[8], ",");
    self.checkpoint = {};
    for i, v in pairs(ids) do
        table.insert(self.checkpoint, v);
    end
    self.ehp = bossConf[9];
    self.kill = bossConf[10];      ---特殊奖励(击杀奖励)
    self.shoptype = bossConf[11];
    self.bgm = bossConf[12];

    self.activityType = activityConf[2];
    ---商店开启时间
    local activityTime = TimeControl.GetTimeTable(activityConf[5]);
    self.beginTime = Global.TimeToDate(activityTime.openTime);
    self.endTime = Global.TimeToDate(activityTime.endTime);
    ---战斗开启时间
    local battleTime = TimeControl.GetTimeTable(activityConf[15]);
    self.battleEndTime = Global.TimeToDate(battleTime.endTime);
    
    self.BossData = {}
    for i, value in pairs(JcbossLocalData.tab) do
        if value[2] == activityID then
            if nil == self.BossData[value[8]] then
                local bossDta = MultiBossData.New(value);
                self.BossData[value[8]] = bossDta
            else
                self.BossData[value[8]]:PushConfig(value);
            end
        end
    end
    self.sysLockNum = 1107
    self.challengeInfo = nil;
    self.testChallengeInfo = {};
end

function MultiBossActivityData:GetLevelCount()
    if nil == self.BossData then
        return 0;
    end
    return #self.BossData;
end

function MultiBossActivityData:GetBossCount(level)
    if nil == self.BossData or nil == self.BossData[level] then
        return nil;
    end
    return self.BossData[level]:GetBossCount();
end

function MultiBossActivityData:GetBossDetail(level, idx)
    if nil == self.BossData or nil == self.BossData[level] then
        return nil;
    end
    return self.BossData[level]:GetDetail(idx);
end

function MultiBossActivityData:ClearChallengeInfo()
    self.challengeInfo = {};
end

function MultiBossActivityData:AddChallengeInfo(info)
    if nil == info then
        return;
    end
    table.insert(self.challengeInfo, info);
    assert(#self.challengeInfo == info.index);
end

function MultiBossActivityData:GetCurLevel()
    for k, v in pairs(self.BossData) do
        if self.challengeInfo[1].bossID == v:GetDetail(1).id then
            return k;
        end
    end
    return 1;
end

function MultiBossActivityData:GetUsedDriver()
    local ret = {};
    for i, info in pairs(self.challengeInfo) do
        for j, id in pairs(info.lockRoleID) do
            ret[id] = true;
        end
    end
    return ret;
end

function MultiBossActivityData:GetBossIdx()
    return #self.challengeInfo + 1;
end

function MultiBossActivityData:GetCurBossDetail(level)
    if nil == self.BossData or nil == self.BossData[level] then
        return nil;
    end
    return self.BossData[level]:GetDetail(self:GetBossIdx());
end

function MultiBossActivityData:ClearTestChallengeInfo()
    self.testChallengeInfo = {};
end

function MultiBossActivityData:AddTestChallengeInfo(info)
    table.insert(self.testChallengeInfo, info);
    assert(#self.testChallengeInfo == info.index);
end

function MultiBossActivityData:GetTestUsedDriver()
    local ret = {};
    for i, info in pairs(self.testChallengeInfo) do
        for j, id in pairs(info.lockRoleID) do
            ret[id] = true;
        end
    end
    return ret;
end

function MultiBossActivityData:GetTestBossIdx()
    return #self.testChallengeInfo + 1;
end

function MultiBossActivityData:GetCurTestBossDetail(level)
    if nil == self.BossData or nil == self.BossData[level] then
        return nil;
    end
    return self.BossData[level]:GetDetail(self:GetTestBossIdx());
end

return MultiBossActivityData