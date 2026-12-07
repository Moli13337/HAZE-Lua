require("LocalData/ActivityLocalData")
require("LocalData/TaskVoidShopLocalData")
require("LocalData/ShoptypeLocalData")
require("LocalData/ShopLocalData")

IntegrationControl = {}

local IntegrationData = {
    activityTable = nil, --活动表 数据
    beginTime = 0,       ---开始时间
    endTime = 0,        ---结束时间
    timeTable = nil,    ---时间表 数据
    activityId = 0,     ---活动id
    TaskVoidShopTable = nil, --商店表 数据
    ShopTypeTable = nil, --商城类型表 数据
    --ShopTable = nil, --商城表 数据
    shoptype = 0, --商城类型
    background = nil, --背景图
    guideGroup = 10, --引导组
}

function IntegrationControl.Init()
    
end

function IntegrationControl.GetIntegrationData(actType)
    for k, v in pairs(ActivityLocalData.tab) do
        if v[2] == actType then
            IntegrationData.activityId = v[1]
            local timeId = v[5]
            IntegrationData.activityTable = v

            IntegrationData.timeTable = TimeControl.GetTimeTable(timeId)
            IntegrationData.beginTime = Global.TimeToDate(IntegrationData.timeTable.openTime)
            IntegrationData.endTime = Global.TimeToDate(IntegrationData.timeTable.endTime)
            IntegrationData.background = v[22]
            break
        end
    end
    for i,v in pairs(TaskVoidShopLocalData.tab) do
        if v[2] == IntegrationData.activityId then
            IntegrationData.TaskVoidShopTable = v
            IntegrationData.shoptype = v[5]
            IntegrationData.guideGroup = v[10]
            break
        end
    end
    --IntegrationData.ShopTypeTable = ShoptypeLocalData.tab[IntegrationData.TaskVoidShopTable[5]]
    for i,v in pairs(ShoptypeLocalData.tab) do
        if v.shopid == tonumber(IntegrationData.shoptype) then
            IntegrationData.ShopTypeTable = v
            break
        end
    end
    return IntegrationData
end

function IntegrationControl.GetActTime()
    return IntegrationData.beginTime, IntegrationData.endTime
end

function IntegrationControl.CheckPowerRedDot()
    local integrationData = IntegrationControl.GetIntegrationData(ActivityControl.activityTypeEnum.INTEGRATIONSHOP)
    
    if integrationData.timeTable == nil then
        return false
    end
    local isMid = Global.isMiddleTime(integrationData.timeTable.openTime, integrationData.timeTable.endTime)
    if isMid == false then --不在活动时间内
        return 
    end
    local m_shopTypeInfo = integrationData.ShopTypeTable
    local coins = string.split(m_shopTypeInfo.icons,';')
    local m_coins = {}
    for _, coin in ipairs(coins) do
        local coinInfos = string.split(coin,',')
        local coinInfo = string.split(coinInfos[1],'_')
        local item = ItemControl.GetItemByIdAndType(tonumber(coinInfo[2]), tonumber(coinInfo[1]))
        if item then
            table.insert(m_coins, {item})
        end
    end

    local isRedDot = false
    local shopItemList = IntegrationControl:GetShopData(integrationData.shoptype)
    for i,v in ipairs(shopItemList) do
        if v.soldOut == 0 then
            local priceGoods = v:GetPrice()
            if priceGoods then
                for i1,v1 in ipairs(m_coins) do
                    for i2,v2 in ipairs(v1) do
                        if priceGoods.goodsID == v2.id and priceGoods.goodsNum <= v2.count then
                            isRedDot = true
                            break
                        end                        
                    end
                    if isRedDot then
                        break
                    end
                end
                if isRedDot then
                    break
                end
            end
        end
    end

    --- 设置红点
    local dotData = RedDotControl.GetDotData("IntegrationShop")
    if dotData then
        dotData:SetState(isRedDot)
    else
        Global.LogError("红点数据'IntegrationShop'不存在")
    end
end

function IntegrationControl:GetShopData(shoptype)
    local shopData = ShopControl.GetCertainTypeShopData(tonumber(shoptype))
    local shopItemList = {}
    for k,v in pairs(shopData) do
        if v.buyCount == v.buyMaxCount and v.buyMaxCount ~= 0 then
            v.soldOut = 1
        else
            v.soldOut = 0
        end
        table.insert(shopItemList,v)
    end
    ---排序
    table.sort(shopItemList,function(a,b)
        if a.soldOut > b.soldOut then
            return false
        elseif a.soldOut < b.soldOut then
            return true
        else
            return a.sortIdx < b.sortIdx
        end
    end)
    return shopItemList
end

function IntegrationControl.Clear()

end






