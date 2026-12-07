-- Code Auto Create Begin
local M = Class('AgeTipsPop_UI', UIBase)
function M:ctor()
    M.super.ctor(self)
    self.Uid = UID.AgeTipsPop_UI
    self.PathPrefab = 'ABOriginal/Prefab/Form/Form[AgeTipsPop_UI].prefab'
    self.Name = 'Form[AgeTipsPop_UI]'
    self.Layer = UILayerLv.Pop
    self.Depth = 1
    -- 没有使用组建缓存列表
    self.CC = {
        -- Image 列表
        {'BlurMask','BlurMask',2},{'Img_AgeTips','Img_AgeTips',2},{'Title','Img_AgeTips/Title',2},{'tiao','Img_AgeTips/Title/tiao',2},{'Btn_Close','Img_AgeTips/Btn_Close',2},{'Image','Img_AgeTips/Btn_Close/Image',2},{'ScrollView','Img_AgeTips/Scroll View',2},{'Viewport','Img_AgeTips/Scroll View/Viewport',2},
        -- TextMeshProUGUI 列表
        {'Text_Title','Img_AgeTips/Title/Text_Title',20},{'Text_Shuoming','Img_AgeTips/Scroll View/Viewport/Content/Text_Shuoming',20},
    }
end
-- Code Auto Create End
require("LocalData/AgreeLocalData")
function M:OnInit()
    self.Data = AgreeLocalData.tab[3]
    for i, v in ipairs(AgreeLocalData.tab) do
        if v.type == 5 then
            self.Data = v
            break
        end
    end
    UIEvent.LuaClick(self.BlurMask().gameObject,function()
        MgrUI.ClosePop(UID.AgeTipsPop_UI)
    end)
end

function M:OnShow(args)
    self.Text_Title().text = self.Data.title
    self.Text_Shuoming().text = self.Data.data
end
return M