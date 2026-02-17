-- =========================================================
-- Hammerspoon 主配置文件 (入口文件)
-- =========================================================
-- 架构说明:
-- 本文件 (init.lua) 不包含具体逻辑，只负责加载子模块。
-- 所有具体功能代码都在 ~/.hammerspoon/modules/ 目录下。
--
-- 模块列表:
-- 1. modules.voice  -> 语音输入法 (Whisper + AI)
-- 2. modules.system -> 系统/访达快捷键微调
-- =========================================================

-- 过滤 Hammerspoon 核心的扩展加载噪音日志，保留业务日志。
local _raw_print = print
print = function(...)
  if select("#", ...) == 1 then
    local s = select(1, ...)
    if type(s) == "string" then
      if s:match("^%s*%-%- Loading extension: ")
        or s:match("^%s*%-%- Loading extensions: ")
        or s:match("^%s*%-%- Lazy extension loading enabled")
        or s:match("^%s*%-%- Loading .+init%.lua")
        or s:match("^%s*%-%- Done%.$")
      then
        return
      end
    end
  end
  return _raw_print(...)
end

-- 压低 hotkey 模块日志级别，避免输出 “Enabled hotkey ...” 噪音。
if hs.hotkey and hs.hotkey.setLogLevel then
  hs.hotkey.setLogLevel("warning")
end

-- 加载: 语音输入模块 (Option+Space / Cmd+Space 等配置)
require("modules.voice")

-- 加载: 系统微调模块 (Ctrl+Y 隐藏文件等)
require("modules.system")

-- 加载完成提示
hs.alert.show("✅ 已加载", 1.5)

-- 加载: 窗口管理模块 (Ctrl+Cmd+方向键)
require("modules.window")
