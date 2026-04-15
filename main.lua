-- Parquet 文件预览插件
-- 用于在 Yazi 中预览 Parquet 数据文件
local M = {}

-- 检查 duckdb 是否可用
local function check_duckdb()
	local handle = io.popen("which duckdb 2>/dev/null && echo 'found' || echo 'not_found'")
	local result = handle:read("*a")
	handle:close()
	return result:match("found") ~= nil
end

-- 预览 Parquet 文件内容
function M:peek(job)
	-- 检查依赖
	if not check_duckdb() then
		ya.preview_widget(
			job,
			ui.Text.parse("Error: duckdb command not found.\nPlease install DuckDB:\n\nmacOS: brew install duckdb\nLinux: Download from duckdb.org"):area(job.area)
		)
		return
	end

	local file = tostring(job.file.url)

	-- 执行 duckdb DESCRIBE 命令
	local cmd = string.format('duckdb -c "DESCRIBE SELECT * FROM read_parquet(\'%s\')" 2>&1', file:gsub("'", "''"))
	local handle = io.popen(cmd)
	local output = handle:read("*a")
	handle:close()

	-- 检查是否有错误
	if output:match("Error") or output:match("Error:") then
		ya.preview_widget(
			job,
			ui.Text.parse("Error reading Parquet file:\n" .. output):area(job.area)
		)
		return
	end

	-- 分行处理滚动
	local lines = {}
	for line in output:gmatch("[^\r\n]+") do
		table.insert(lines, line)
	end

	-- 处理分页
	local limit = job.area.h
	local start_line = (job.skip or 0) + 1
	local end_line = math.min(start_line + limit - 1, #lines)

	-- 提取当前页的行
	local page_lines = {}
	for i = start_line, end_line do
		table.insert(page_lines, lines[i])
	end

	-- 显示内容
	ya.preview_widget(job, ui.Text.parse(table.concat(page_lines, "\n")):area(job.area):wrap(ui.Wrap.NO))
end

-- 处理预览滚动
function M:seek(job)
	local h = cx.active.current.hovered
	if h and h.url == job.file.url then
		ya.emit("peek", {
			math.max(0, cx.active.preview.skip + job.units),
			only_if = job.file.url,
		})
	end
end

return M
