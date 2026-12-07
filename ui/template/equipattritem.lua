-- Code Auto Create Begin
local M = Class('equipAttrItem', UIItemBase)
function M:ctor()
    M.super.ctor(self)
    self.PathPrefab = 'ABOriginal/UI/Prefab/Template/equipAttrItem.prefab'
    -- 没有使用组建缓存列表
    self.CC = {
        -- Image 列表
        {'equipAttrItem','/',2},{'Icon','Icon',2},
        -- UITemplate 列表
        {'equipAttrItem01','/',10},
        -- TextMeshProUGUI 列表
        {'NameTxt','NameTxt',20},{'InfoTxt','InfoTxt',20},
    }
end
-- Code Auto Create End

function M:OnUpdateUI(pdata)
    local data = pdata[1]
    MgrRes.LoadSprite(self.Icon(),data.attrIcon)
    self.NameTxt().text = data.attrName
    self.InfoTxt().text = data.attribute .. (data.type == 1 and "%" or "")
end
return M