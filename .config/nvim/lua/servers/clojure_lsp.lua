-- ================================================================================================
-- TITLE : clojure_lsp (Clojure Language Server) LSP Setup
-- LINKS :
-- ================================================================================================

--- @param capabilities table LSP client capabilities (typically from nvim-cmp or similar)
--- @return nil
return function(capabilities)
	vim.lsp.config("clojure_lsp", {
		capabilities = capabilities,
		filetypes = {
			"clojure",
			"clojurescript",
			"edn",
		},
		-- settings = {},
	})
end
