require("LocalData/OffensivebattleLocalData")
require("LocalData/ActivityLocalData")
require("LocalData/TimeLocalData")
require("LocalData/JcbossLocalData")
require("LocalData/MonsterLocalData")
---@class CooperationActivityData 活动数据
CooperationActivityData = Class("CooperationActivityData")
-------------构造方法-------------
function CooperationActivityData:ctor()
    self.id = 0             ---ID 984011001之类
    self.activityID = 0     ---活动ID
    self.activityType = 0   ---活动类型，攻坚、据守
    self.name = ""          ---活动名
    self.version = 0        ---版本号
    self.bossId = 0         ---BossID
    self.bossnum = 0        ---左边、右边
    self.diff = 0           ---难度
    self.diffIcon = 0       ---难度 菱形小图标
    self.diffBgSp = 0       ---难度 itemBg图
    self.diffBossSp = 0     ---难度Boss图标
    self.diffStr = ""        ---难度str
    self.bossShowSp = 0     ---Boss展示
    self.map = ""           ---地图
    self.recomlevel = 0     ---推荐等级
    self.ContinuousCombatType = 0     ---站位类型
    self.prohibit = 0       ---禁用技能
end

function CooperationActivityData:PushData(tab,type,bossId,map)
    self.id = tab.id
    self.activityID = tab.activityid
    self.activityType = type
    self.version = tab.version
    self.bossnum = tab.bossnum
    self.diff = tab.bossdifficulty
    self.diffIcon = tab.levelicon
    self.diffBgSp = tab.levelbg
    self.diffBossSp = tab.thumbnail_drawing
    self.diffStr = tab.leveltxt
    self.bossShowSp = tab.bossshowcase
    self.bossId = bossId
    self.recomlevel = tab.recomlevel
    self.ContinuousCombatType = tab.continuouscombattype
    self.prohibit = tab.prohibit
    for i,v in pairs(MonsterLocalData.tab) do
        if v[1] == self.bossId then
            self.name = v[2]
            break
        end
    end
    if self.activityType == 1000 then
        for i,v in pairs(OffensivebattleLocalData.tab) do
            if self.id == v.id then
                self.map = v.map
                break
            end
        end
    end
    if self.activityType == 2000 then
        for i,v in pairs(DefensivebattleLocalData.tab) do
            if self.id == v.id then
                self.map = v.map
                break
            end
        end
    end
end



return CooperationActivityData