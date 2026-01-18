-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- Source - https://stackoverflow.com/a
-- Posted by Micah Lindstrom
-- Retrieved 2026-01-18, License - CC BY-SA 4.0

--OS detection
local mySysname = vim.loop.os_uname().sysname
local isMac = mySysname == "Darwin"
local isLinux = mySysname == "Linux"
local isWin = mySysname:find("Windows") and true or false
local isWsl = isLinux and vim.loop.os_uname().release:find("Microsoft") and true or false
--Set shell
if isWin then
	if vim.fn.executable("pwsh") == 1 then
		vim.opt.shell = "pwsh" --"pwsh" for 7.x if installed
		vim.opt.shellcmdflag = [[
-NoLogo -NoExit -Command "&{Import-Module 'C:\Program Files\Microsoft Visual Studio\18\Community\Common7\Tools\Microsoft.VisualStudio.DevShell.dll'; Enter-VsDevShell 1aa6dca7 -SkipAutomaticLocation -DevCmdArguments '-arch=x64 -host_arch=x64 -no_logo'}"
]]

		vim.opt.shellquote = ""
		vim.opt.shellxquote = ""
	else
		vim.opt.shell = "powershell" --"powershell" for 5.x
	end
end
