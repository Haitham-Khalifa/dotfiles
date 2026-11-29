local ok, jdtls = pcall(require, "jdtls")
if not ok then
	return
end

local mason = vim.fn.stdpath("data") .. "/mason"
local jdtls_path = mason .. "/packages/jdtls"
local launcher_jar = vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar")
local config_os = jdtls_path .. "/config_linux"
local lombok_jar = jdtls_path .. "/lombok.jar" -- ships with Mason's jdtls package

if launcher_jar == "" then
	vim.notify("jdtls is not installed. Run :Mason", vim.log.levels.WARN)
	return
end

-- Project root and a per-project workspace (keyed by root, not by cwd)
local root_dir = vim.fs.root(0, {
	{ "mvnw", "gradlew", "settings.gradle", "settings.gradle.kts", ".git" },
	{ "pom.xml", "build.gradle", "build.gradle.kts" },
}) or vim.fn.getcwd()
local workspace_dir = vim.fn.stdpath("cache")
	.. "/jdtls/workspace/"
	.. vim.fn.fnamemodify(root_dir, ":t")
	.. "_"
	.. vim.fn.sha256(root_dir):sub(1, 8)

-- Debug + test bundles (install java-debug-adapter and java-test via Mason)
local bundles = {}
local function glob_list(pattern)
	return vim.split(vim.fn.glob(pattern), "\n", { trimempty = true })
end
vim.list_extend(
	bundles,
	glob_list(mason .. "/packages/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar")
)
for _, jar in ipairs(glob_list(mason .. "/packages/java-test/extension/server/*.jar")) do
	local name = vim.fn.fnamemodify(jar, ":t")
	if name ~= "com.microsoft.java.test.runner-jar-with-dependencies.jar" and name ~= "jacocoagent.jar" then
		table.insert(bundles, jar)
	end
end

-- Capabilities (nvim-cmp + jdtls extensions)
local capabilities = vim.lsp.protocol.make_client_capabilities()
local has_cmp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
if has_cmp then
	capabilities = vim.tbl_deep_extend("force", capabilities, cmp_lsp.default_capabilities())
end
local extended = vim.deepcopy(jdtls.extendedClientCapabilities)
extended.resolveAdditionalTextEditsSupport = true

-- JDK used for compiling your projects (derived from `java` on PATH, or JAVA_HOME)
local java_home = vim.env.JAVA_HOME or vim.fn.fnamemodify(vim.fn.resolve(vim.fn.exepath("java")), ":h:h")

local config = {
	cmd = {
		"java",
		"-Declipse.application=org.eclipse.jdt.ls.core.id1",
		"-Dosgi.bundles.defaultStartLevel=4",
		"-Declipse.product=org.eclipse.jdt.ls.core.product",
		"-Xmx2G",
		"-javaagent:" .. lombok_jar,
		"--add-modules=ALL-SYSTEM",
		"--add-opens",
		"java.base/java.util=ALL-UNNAMED",
		"--add-opens",
		"java.base/java.lang=ALL-UNNAMED",
		"-jar",
		launcher_jar,
		"-configuration",
		config_os,
		"-data",
		workspace_dir,
	},
	root_dir = root_dir,
	capabilities = capabilities,
	init_options = {
		bundles = bundles,
		extendedCapabilities = extended,
	},
	settings = {
		java = {
			signatureHelp = { enabled = true },
			contentProvider = { preferred = "fernflower" },
			eclipse = { downloadSources = true },
			maven = { downloadSources = true },
			references = { includeDecompiledSources = true },
			format = { enabled = false }, -- formatting is handled by conform (google-java-format)
			inlayHints = { parameterNames = { enabled = "all" } },
			completion = {
				favoriteStaticMembers = {
					"org.junit.Assert.*",
					"org.junit.Assume.*",
					"org.junit.jupiter.api.Assertions.*",
					"org.junit.jupiter.api.Assumptions.*",
					"org.junit.jupiter.api.DynamicContainer.*",
					"org.junit.jupiter.api.DynamicTest.*",
					"org.mockito.Mockito.*",
				},
			},
			sources = {
				organizeImports = { starThreshold = 9999, staticStarThreshold = 9999 },
			},
			configuration = {
				runtimes = {
					{ name = "JavaSE-25", path = java_home, default = true },
					-- Add more JDKs if a project needs them, e.g.:
					-- { name = "JavaSE-21", path = "/usr/lib/jvm/java-21-openjdk" },
				},
			},
		},
	},
}

config.on_attach = function(_, bufnr)
	jdtls.setup_dap({ hotcodereplace = "auto" })
	require("jdtls.dap").setup_dap_main_class_configs()

	local function map(mode, lhs, rhs, desc)
		vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
	end
	map("n", "<leader>jo", jdtls.organize_imports, "Java: organize imports")
	map("n", "<leader>jv", jdtls.extract_variable, "Java: extract variable")
	map("v", "<leader>jv", function()
		jdtls.extract_variable(true)
	end, "Java: extract variable")
	map("n", "<leader>jc", jdtls.extract_constant, "Java: extract constant")
	map("v", "<leader>jc", function()
		jdtls.extract_constant(true)
	end, "Java: extract constant")
	map("v", "<leader>jm", function()
		jdtls.extract_method(true)
	end, "Java: extract method")
	map("n", "<leader>jt", jdtls.test_nearest_method, "Java: test nearest method")
	map("n", "<leader>jT", jdtls.test_class, "Java: test class")
end

jdtls.start_or_attach(config)
