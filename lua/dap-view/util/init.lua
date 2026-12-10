local M = {}

local api = vim.api

M.inverted_directions = {
    above = "below",
    below = "above",
    right = "left",
    left = "right",
}

---@param bufnr? integer
M.is_buf_valid = function(bufnr)
    return bufnr and api.nvim_buf_is_valid(bufnr)
end

---@param winnr? integer|false
M.is_win_valid = function(winnr)
    return winnr and api.nvim_win_is_valid(winnr)
end

---@param path string
---@return integer
M.bufnr_from_path = function(path)
    -- `vim.uri_*` functions were deprecated in favor of `vim.uri` in 0.13
    if vim.uri and vim.uri.to_buf then
        return vim.uri.to_buf(vim.uri.from_fname(path))
    end
    return vim.uri_to_bufnr(vim.uri_from_fname(path))
end

---@param bufnr integer
---@param start integer
---@param end_ integer
---@param strict_indexing boolean
---@param replacement string[]
M.set_lines = function(bufnr, start, end_, strict_indexing, replacement)
    vim.bo[bufnr].modifiable = true
    api.nvim_buf_set_lines(bufnr, start, end_, strict_indexing, replacement)
    vim.bo[bufnr].modifiable = false
end

return M
