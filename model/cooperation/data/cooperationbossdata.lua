--协同作战Boss数据 (这个类仿照StormBossData)
CooperationBossData = Class('CooperationBossData')

---构造方法
function CooperationBossData:ctor(id)
    self.id = id                    ---魔王ID
    self.activityid = nil           ---活动ID
    self.monster = nil              ---魔王战斗数据
    self.map = nil                  ---战斗地图
    self.thumbnail_map = nil        ---背景图
    self.thumbnail_drawing = nil    ---模拟战Boss图标
    self.maxHp = 0                  ---魔王最大血量
    self.type = 0                   ---挑战难度
    self.recomlevel = 0             ---推荐等级
    self.integral = 0               ---积分倍率
    self.prohibit = nil             ---UI显示用禁用技能表
    self.monsterData = {}           ---连讨怪物数据
    self.ContinuousCombatType = 0   ---站位类型
    self.BossData = nil             ---BOSS数据
    self.diff = 0                   ---难度
end

---添加配置
function CooperationBossData:PushConfig(config, type)
    table.insert(self.monsterData, CooperationBossData:CreateMonsters(config.monster))    
    self.BossData = self.monsterData[1][1]
    if type == 1000 then
        self.maxHp = tonumber(config.singlehealth)
    else
        local healthArr = string.split(config.enemyhealth,"_")
        self.maxHp = tonumber(healthArr[2])
    end
    self.diff = config.bossdifficulty
end

---@return --MonsterData[] 创建关卡怪物数据
---@return RoleData[] 创建关卡怪物数据
function CooperationBossData:CreateMonsters(str)
    if str == "0" then
        ---为空不创建
        return nil
    end
    local mList = {}
    local list = string.split(str,";")
    for i, v in ipairs(list) do
        if v ~= "" then
            local data = string.split(v,"_")
            local id = tonumber(data[1])
            local star = tonumber(data[2])
            local level = tonumber(data[3])
            local isAwaken = tonumber(data[4])
            local skillLv = tonumber(data[5])
            local sIndex = tonumber(data[6])
            local scale = tonumber(data[7])
            local isBoss = tonumber(data[8])
            local core1Id = tonumber(data[9])
            local core1properties = tonumber(data[10])
            local core1skill = tonumber(data[11])
            local core2Id = tonumber(data[12])
            local core2properties = tonumber(data[13])
            local core2skill = tonumber(data[14])
            local atkOrder = i
            mList[#mList + 1] = MonsterControl.CreateSingleMonster(id,star,level,isAwaken,skillLv,sIndex,scale,isBoss,core1Id,core1properties,core1skill,core2Id,core2properties,core2skill,atkOrder)
        end
    end
    return mList
end

---战斗怪物属性
---str 属性名 battleTimes 连战场次
function CooperationBossData:GetBattleAllMonster(str,battleTimes)
    local arr = {}
    local mosterData = self.monsterData[battleTimes]
    if mosterData == nil or #mosterData == 0 then
        --Log.Error("关卡战斗怪物需要配置,ID:"..self.id)
        return arr
    end
    for i, v in ipairs(mosterData) do
        if str == "Id" then
            arr[i] = v.id
        elseif str == "Level" then
            arr[i] = v.level
        elseif str == "Star" then
            arr[i] = v.star
        elseif str == "Awaken" then
            arr[i] = v.awaken
        elseif str == "SkillLv" then
            arr[i] = v.skillLevel
        elseif str == "SIndex" then
            arr[i] = v.sIndex
        elseif str == "Scale" then
            arr[i] = v.scale
        elseif str == "IsBoss" then
            arr[i] = v.isBoss
        elseif str == "Core1" then
            arr[i] = v.core1Id
        elseif str == "CoreProperties1" then
            arr[i] = v.core1properties
        elseif str == "CoreSkill1" then
            arr[i] = v.core1skill
        elseif str == "Core2" then
            arr[i] = v.core2Id
        elseif str == "CoreProperties2" then
            arr[i] = v.core2properties
        elseif str == "CoreSkill2" then
            arr[i] = v.core2skill
        end
    end
    return arr
end

function CooperationBossData:GetMonsterDataById(_id)
    local t = StormControl.GetBattleContinu()
    local tMonsterData = self.monsterData[1]
    for i, v in ipairs(tMonsterData) do
        if v.id == _id then
            return v
        end
    end
end

return CooperationBossData