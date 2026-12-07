MultiBossData = Class('MultiBossData')

function MultiBossData:ctor(config)
    self.activityid = config[2];         ---活动ID
    self.type = config[8];               ---挑战难度
    self.bossDetails = {};
    self:PushConfig(config);
end
---添加配置
function MultiBossData:PushConfig(config)
    if self.activityid ~= config[2] or self.type ~= config[8] then
        return;
    end
    -- 新字段config[22] 1 2 代表连续boss的第一个和第二个，其他代表不是连续boss
    local detail = StormBossData.New();
    detail:PushConfig(config);
    self.bossDetails[config[22]] = detail;
end

function MultiBossData:GetBossCount()
    return #self.bossDetails;
end

function MultiBossData:GetDetail(idx)
    return self.bossDetails[idx];
end

return MultiBossData