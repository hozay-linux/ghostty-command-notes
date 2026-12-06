hl.window_rule({
    name = "command-notes-panel",
    match = { title = "^Command Notes$" },
    size = "499 359",
    move = "monitor_w-513 47",
    float = true,
})

hl.on("window.close", function(closing)
    if not closing or closing.class ~= "com.mitchellh.ghostty"
        or closing.initial_title == "Command Notes" or not closing.workspace then
        return
    end

    local notes
    for _, window in ipairs(hl.get_windows()) do
        if window.mapped and window.workspace and window.workspace.id == closing.workspace.id
            and window.class == "com.mitchellh.ghostty" and window.address ~= closing.address then
            if window.initial_title == "Command Notes" then
                notes = window
            else
                return
            end
        end
    end

    if notes then
        hl.dispatch(hl.dsp.window.close({ window = "address:" .. notes.address }))
    end
end)
