-- which-key labels for vim-sexp, which maps to <Plug>(sexp_*) without descriptions.
-- Keyed by the <Plug> name, so the labels follow any remapping.
local descriptions = {
    move_to_prev_bracket = "Previous bracket",
    move_to_next_bracket = "Next bracket",
    move_to_prev_element_head = "Previous element start",
    move_to_next_element_head = "Next element start",
    move_to_prev_element_tail = "Previous element end",
    move_to_next_element_tail = "Next element end",
    move_to_prev_top_element = "Previous top-level form",
    move_to_next_top_element = "Next top-level form",
    select_prev_element = "Select previous element",
    select_next_element = "Select next element",

    flow_to_prev_open = "Back and out to opening bracket",
    flow_to_next_open = "Forward and into opening bracket",
    flow_to_prev_close = "Back and into closing bracket",
    flow_to_next_close = "Forward and out to closing bracket",
    flow_to_prev_leaf_head = "Previous atom start",
    flow_to_next_leaf_head = "Next atom start",
    flow_to_prev_leaf_tail = "Previous atom end",
    flow_to_next_leaf_tail = "Next atom end",

    swap_element_backward = "Move element left",
    swap_element_forward = "Move element right",
    swap_list_backward = "Move list backward",
    swap_list_forward = "Move list forward",
    capture_prev_element = "Slurp: pull in previous element",
    capture_next_element = "Slurp: pull in next element",
    emit_head_element = "Barf: push out first element",
    emit_tail_element = "Barf: push out last element",

    indent = "Indent form",
    indent_top = "Indent top-level form",
    indent_and_clean = "Indent and tidy form",
    indent_and_clean_top = "Indent and tidy top-level form",
    align_comments = "Align comments in form",
    align_comments_top = "Align comments in top-level form",

    put_after = "Paste after",
    put_before = "Paste before",
    put_after_op = "Paste after (motion)",
    put_before_op = "Paste before (motion)",
    put_at_head = "Paste at list start",
    put_at_tail = "Paste at list end",
    replace = "Replace with register",
    replace_P = "Replace, keep register",
    replace_op = "Replace with register (motion)",
    replace_op_P = "Replace, keep register (motion)",

    round_head_wrap_list = "Wrap list in (), cursor at start",
    round_tail_wrap_list = "Wrap list in (), cursor at end",
    square_head_wrap_list = "Wrap list in [], cursor at start",
    square_tail_wrap_list = "Wrap list in [], cursor at end",
    curly_head_wrap_list = "Wrap list in {}, cursor at start",
    curly_tail_wrap_list = "Wrap list in {}, cursor at end",
    round_head_wrap_element = "Wrap element in (), cursor at start",
    round_tail_wrap_element = "Wrap element in (), cursor at end",
    square_head_wrap_element = "Wrap element in [], cursor at start",
    square_tail_wrap_element = "Wrap element in [], cursor at end",
    curly_head_wrap_element = "Wrap element in {}, cursor at start",
    curly_tail_wrap_element = "Wrap element in {}, cursor at end",

    insert_at_list_head = "Insert at list start",
    insert_at_list_tail = "Insert at list end",
    splice_list = "Splice: remove list brackets",
    convolute = "Convolute: swap nesting",
    raise_list = "Raise list over parent",
    raise_element = "Raise element over parent",
    clone_list = "Duplicate list",
    clone_element = "Duplicate element",

    outer_list = "Around list",
    inner_list = "Inside list",
    outer_top_list = "Around top-level form",
    inner_top_list = "Inside top-level form",
    outer_string = "Around string",
    inner_string = "Inside string",
    outer_element = "Around element",
    inner_element = "Inside element",
    outer_child_head = "Around child (from start)",
    inner_child_head = "Inside child (from start)",
    outer_child_tail = "Around child (from end)",
    inner_child_tail = "Inside child (from end)",
}

return function(buf)
    local specs = {}
    for _, mode in ipairs({ "n", "x", "o" }) do
        for _, map in ipairs(vim.api.nvim_buf_get_keymap(buf, mode)) do
            local name = (map.rhs or ""):match("^<Plug>%(sexp_(.+)%)$")
            if name and descriptions[name] then
                specs[#specs + 1] = { map.lhs, desc = descriptions[name], mode = mode, buffer = buf }
            end
        end
    end
    require("which-key").add(specs)
end
