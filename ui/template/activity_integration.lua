-- Code Auto Create Begin
local M = Class('Activity_Integration', UIItemBase)
function M:ctor()
    M.super.ctor(self)
    self.PathPrefab = 'ABOriginal/UI/Prefab/Template/Activity_Integration.prefab'
    -- 没有使用组建缓存列表
    self.CC = {
        -- Image 列表
        {'bg','bg',2},{'Shop','Shop',2},{'UpperRightPanel','UpperRightPanel',2},{'CoinItem','UpperRightPanel/CoinItem',2},{'ImgBg','UpperRightPanel/CoinItem/ImgBg',2},{'ImgCoin','UpperRightPanel/CoinItem/ImgCoin',2},{'CoinRoot','UpperRightPanel/CoinRoot',2},{'Img_Help','UpperRightPanel/Img_Help',2},
        -- Button 列表
        {'Img_Help01','UpperRightPanel/Img_Help',4},
        -- UITemplate 列表
        {'Activity_Integration','/',10},{'PlotReviewShopItem','Shop/CommodityItemScroll/item/PlotReviewShopItem',10},
        -- RawImage 列表
        {'CommodityItemScroll','Shop/CommodityItemScroll',15},{'Content','Shop/CommodityItemScroll/Content',15},
        -- LoopScrollRect 列表
        {'CommodityItemScroll01','Shop/CommodityItemScroll',18},
        -- TextMeshProUGUI 列表
        {'TextCount','UpperRightPanel/CoinItem/TextCount',20},{'Text_Date','Text_Date',20},
    }
end
-- Code Auto Create End
function M:OnInit()
    --UIEvent.LuaClick(self.Btn_Back().gameObject, Handle(self, function()
    --    MgrUI.GoBack()
    --end))
    UIEvent.LuaClick(self.Img_Help01().gameObject, function()
        ActiveTutorialControl.OpenGuide(self.integrationData.guideGroup)
    end)
    Event.Add("PlotReviewShopRefresh", Handle(self, self.OnShopRefresh))
    Event.Add(EID.HuoDongPopClose, Handle(self, self.OnClose))
    self.CommodityItemScroll01():SetLuaCellEvent(Handle(self, self.OnScrollItemRender))
    self.m_coins = {}
end
function M:OnClose()
    MgrTimer.Cancel("PlotReviewShopRoleVoice")
    Event.Remove("PlotReviewShopRefresh", Handle(self, self.OnShopRefresh))
end

function M:OnUpdateUI(pData)
    self.activityType = pData[1]
    self.integrationData = IntegrationControl.GetIntegrationData(self.activityType)    
    self.m_shopTypeInfo = self.integrationData.ShopTypeTable
    --添加音效
    MgrSound.AddCue("Audio/role/".. self.m_shopTypeInfo.npcid .. ".acb")
    
    self:refreshShop()
    self:buildCoins()
    self:refreshCoins()
    self:ShowTime()
    --背景图替换
    local bg = self.integrationData.background
    if bg ~= nil then
        MgrRes.LoadLocalizedSprite(self.bg(), bg)
    end
end

function M:OnShopRefresh()
    self:refreshShop()
    self:refreshCoins()
end
function M:OnScrollItemRender(trans, idx)
    trans:GetComponent("UITemplate"):SetData({ self.shopItemList[idx] })
end
function M:refreshShop()
    local shopData = ShopControl.GetCertainTypeShopData(tonumber(self.integrationData.shoptype))
    self.shopItemList = {}
    for k,v in pairs(shopData) do
        if v.buyCount == v.buyMaxCount and v.buyMaxCount ~= 0 then
            v.soldOut = 1
        else
            v.soldOut = 0
        end
        table.insert(self.shopItemList,v)
    end
    ---排序
    table.sort(self.shopItemList,function(a,b)
        if a.soldOut > b.soldOut then
            return false
        elseif a.soldOut < b.soldOut then
            return true
        else
            return a.sortIdx < b.sortIdx
        end
    end)
    self.CommodityItemScroll01().totalCount = #self.shopItemList
    self.CommodityItemScroll01():RefillCells()
end
function M:buildCoins()
    local coins = string.split(self.m_shopTypeInfo.icons,';')
    if #self.m_coins >= #coins then
        return
    end
    for _, coin in ipairs(coins) do
        local obj = GameObject.Instantiate(self.CoinItem().gameObject, self.CoinRoot().transform, false)
        obj:SetActive(true)
        local imgCoin = CJNUIMgr.GetSunUseName(obj, "ImgCoin"):GetComponent("Image")
        local textCount = CJNUIMgr.GetSunUseName(obj, "TextCount"):GetComponent("TextMeshProUGUI")
        local coinInfos = string.split(coin,',')
        local coinInfo = string.split(coinInfos[1],'_')
        local item = ItemControl.GetItemByType(tonumber(coinInfo[1]), tonumber(coinInfo[2]))
        if item then
            MgrRes.LoadSprite(imgCoin, "Item/".. item.icon)
        end
        table.insert(self.m_coins, {
            com = textCount,
            id = tonumber(coinInfo[2]),
            type = tonumber(coinInfo[1]),
        })
    end
end
function M:refreshCoins()
    for _, info in ipairs(self.m_coins) do
        local item = ItemControl.GetItemByIdAndType(info.id, info.type)
        if item then
            info.com.text = JNStrTool.numberAbbr(item.count)
        else
            info.com.text = 0
        end
    end
end

function M:ShowTime()
    local beginTime,endTime = IntegrationControl.GetActTime()
    local tBegin = string.split(beginTime,"-")
    local tEnd = string.split(endTime,"-")
    local tStr = tBegin[1].."/"..tBegin[2].."/"..tBegin[3].." "..tBegin[4]..":"..tBegin[5].." - "..tEnd[1].."/"..tEnd[2].."/"..tEnd[3].." "..tEnd[4]..":"..tEnd[5]
    self.Text_Date().text = tStr
end

return M