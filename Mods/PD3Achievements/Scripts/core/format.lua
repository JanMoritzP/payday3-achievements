-- Number formatting for progress text.
local F = {}

function F.number(n)
    local s = tostring(math.floor(n + 0.5))
    local out = s:reverse():gsub("(%d%d%d)", "%1,"):reverse()
    return (out:gsub("^,", ""):gsub("^%-,", "-"))
end

-- 1234 -> "1.2k", 2500000 -> "2.5M" (for tight HUD spaces); small numbers stay exact.
function F.compact(n)
    local a = math.abs(n)
    local function trim(x) return (string.format("%.1f", x):gsub("%.0$", "")) end
    if a >= 1e9 then return trim(n / 1e9) .. "B" end
    if a >= 1e6 then return trim(n / 1e6) .. "M" end
    if a >= 1e4 then return trim(n / 1e3) .. "k" end
    return F.number(n)
end

function F.duration(sec)
    sec = math.floor(sec)
    local h, m, s = sec // 3600, (sec % 3600) // 60, sec % 60
    if h > 0 then return string.format("%dh %02dm", h, m) end
    if m > 0 then return string.format("%dm %02ds", m, s) end
    return s .. "s"
end

-- kind: "number" | "money" | "duration"; compact: shorter form for the HUD
function F.value(v, kind, compact)
    if kind == "money" then return "$" .. (compact and F.compact(v) or F.number(v)) end
    if kind == "duration" then return F.duration(v) end
    return compact and F.compact(v) or F.number(v)
end

-- ASCII bar, used by the console fallback:  [#####-----]
function F.bar(fraction, width)
    width = width or 10
    local filled = math.floor(math.max(0, math.min(1, fraction)) * width + 0.5)
    return "[" .. string.rep("#", filled) .. string.rep("-", width - filled) .. "]"
end

return F
