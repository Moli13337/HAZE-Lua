--读取到CooperationActivityData
require("Model/Cooperation/Data/CooperationActivityData")
require("LocalData/MultibosspveLocalData")
require("LocalData/OffensivebattleLocalData")
require("LocalData/DefensivebattleLocalData")
require("Model/Cooperation/Data/CooperationBossData")

CooperationControl = {}
---@type CooperationActivityData 协同作战数据


--以后有多个boss，可以把coop1Data也做成一个Data结构，类似CooperationActivityData，然后再这里做成数组存储
local coop1Data = nil --作战boss1
local coop2Data = nil --作战boss2
local beginTime = 0       ---开始时间
local endTime = 0        ---结束时间
local beginBatTime = 0       ---开始战斗时间
local endBatTime = 0        ---结束战斗时间
local activityType = ActivityControl.activityTypeEnum.COOPERATION
local activityTable = nil --协同作战的活动表 数据
local bossCount = 0 --此次协同作战有几个boss（一个攻坚活动算一个）
local multibosspveTable = nil --协同作战新pve玩法表

function CooperationControl.Init()
    CooperationControl.GetCooperationData()
    --StormViewModel.SendStormBossData2()--这里应该获取一些协同作战的服务器数据
end

---获取协同作战活动数据
function CooperationControl.GetCooperationData(actType)
    if coop1Data ~= nil and coop2Data ~= nil then
        return coop1Data,coop2Data
    end

    CooperationControl.InitData()

    if actType ~= nil then
        activityType = actType        
    end
    local activityId = nil
    local version = nil
    local timeId = 0
    for k, v in pairs(ActivityLocalData.tab) do
        if v[2] == activityType then
            activityId = v[1]
            timeId = v[5]
            activityTable = v

            local timeTable = TimeControl.GetTimeTable(timeId)
            beginTime = Global.TimeToDate(timeTable.openTime)
            endTime = Global.TimeToDate(timeTable.endTime)

            timeId = v[15]
            timeTable = TimeControl.GetTimeTable(timeId)
            beginBatTime = Global.TimeToDate(timeTable.openTime)
            endBatTime = Global.TimeToDate(timeTable.endTime)
            break
        end
    end
    if activityId == nil then
        return coop1Data,coop2Data
    end
    
    --查找对应的 协同作战 新pve玩法表，获取活动id、版本号、bossnum、bosstype
    --内部再查找具体战斗数据
    for i,v in pairs(MultibosspveLocalData.tab) do
        if v.activityid == activityId then
            coop1Data.activityId = activityId
            coop2Data.activityId = activityId
            coop1Data.version = v.version
            coop2Data.version = v.version
            local bossTypeNums = split(v.bosstype,",")
            local bossNumNums = split(v.bossnum,",")
            local bossIds = split(v.bossid,",")
            coop1Data.type = bossTypeNums[1]
            coop2Data.type = bossTypeNums[2]
            coop1Data.bossnum = bossNumNums[1]
            coop2Data.bossnum = bossNumNums[2]
            coop1Data.bossId = bossIds[1]
            coop2Data.bossId = bossIds[2]
            bossCount = #bossNumNums
            if coop1Data.type and coop2Data.type and coop1Data.bossnum and coop2Data.bossnum then
                print("拆分成功: " .. coop1Data.type .. " 和 " .. coop2Data.type.. " 和 " ..coop1Data.bossnum .. " 和 " .. coop2Data.bossnum)
            else
                print("字段格式异常，无法解析为两个数字")
                return coop1Data,coop2Data
            end
            multibosspveTable = v
            break
        end
    end

    GetCoopData(coop1Data,timeId)
    GetCoopData(coop2Data,timeId)
    
    return  coop1Data,coop2Data
end

function GetCoopData(curdata,timeId)
    local index = 1
    if curdata.type == 1000 then
        for i,v in pairs(OffensivebattleLocalData.tab) do
            if v.activityid == curdata.activityId and v.version == curdata.version and v.bossnum == curdata.bossnum then
                local coopActData = CooperationActivityData.New()
                coopActData:PushData(v,curdata.type,curdata.bossId)
                curdata.config[index] = coopActData
                local coopBossData = CooperationBossData.New()
                coopBossData:PushConfig(v,curdata.type)
                curdata.bossData[index] = coopBossData
                index = index + 1
            end
        end
    elseif curdata.type == 2000 then
        for i,v in pairs(DefensivebattleLocalData.tab) do
            if v.activityid == curdata.activityId and v.version == curdata.version and v.bossnum == curdata.bossnum then
                local coopActData = CooperationActivityData.New()
                coopActData:PushData(v,curdata.type,curdata.bossId)
                curdata.config[index] =  coopActData
                local coopBossData = CooperationBossData.New()
                coopBossData:PushConfig(v,curdata.type)
                curdata.bossData[1] = coopBossData
            end
        end
    end
    ---排序
    table.sort(curdata.config,function(a,b)
        return a.diff < b.diff
    end)
    table.sort(curdata.bossData,function(a,b)
        return a.diff < b.diff
    end)
end

function split(str, delimiter)
    local result = {}
    for match in str:gmatch("([^" .. delimiter .. "]+)") do
        table.insert(result, tonumber(match)) -- 自动转为数字
    end
    return result
end

function CooperationControl.GetActTime()
    return beginTime, endTime
end

function CooperationControl.GetBattleTime()
    return beginTime, endTime
end

function CooperationControl.GetActType()
    return activityType
end

--获取协同作战活动表数据
function CooperationControl.GetActTable()
    return activityTable
end

function CooperationControl.GetBossCount()
    return bossCount
end

function CooperationControl.GetMultibosspveTable()
    return multibosspveTable
end

function CooperationControl.InitData()
    coop1Data = {}
    coop2Data = {}
    coop1Data.type = 0
    coop2Data.type = 0
    coop1Data.bossnum = 0
    coop2Data.bossnum = 0
    coop1Data.activityId = 0
    coop2Data.activityId = 0
    coop1Data.version = 0
    coop2Data.version = 0
    coop1Data.bossId = 0
    coop2Data.bossId = 0
    coop1Data.config = {}
    coop2Data.config = {}
    coop1Data.bossData = {}
    coop2Data.bossData = {}
end

function CooperationControl.Clear()
    CooperationControl.InitData()
    coop1Data = nil
    coop2Data = nil
end