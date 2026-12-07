local u = require("utils")

--- @type vim.lsp.Config
return {
	cmd = { u.home_rel(".local/bin/zls") },
	before_init = function(_, config)
		if not config.root_dir then
			return
		end
		local path = vim.fs.joinpath(config.root_dir, "zls.json")
		if vim.fn.filereadable(path) == 0 then
			return
		end
		local settings = vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
		config.settings = vim.tbl_deep_extend("force", config.settings or {}, { zls = settings })
	end,
}
