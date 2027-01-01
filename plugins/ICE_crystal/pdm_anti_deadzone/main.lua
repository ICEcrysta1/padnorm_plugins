local pulses = {}
local stick_curves

-- 按单调响应曲线寻找能达到目标强度的最小输入。
local function inverse(curve, target)
    local low, high = 0, 1
    for _ = 1, 20 do
        local mid = (low + high) * 0.5
        if curve(mid) < target then
            low = mid
        else
            high = mid
        end
    end
    return high
end

local function signed_threshold(value, threshold)
    if value == 0 then
        return 0
    end
    return value > 0 and threshold or -threshold
end

local function limit_axes(x, y, limit, threshold)
    local strength = math.sqrt(x * x + y * y)
    if strength <= limit then
        return x, y, strength
    end

    local base_x = signed_threshold(x, threshold)
    local base_y = signed_threshold(y, threshold)
    local available = limit * limit - base_x * base_x - base_y * base_y
    if available < 0 then
        local scale = limit / strength
        return x * scale, y * scale, limit
    end

    -- 沿阈值到目标的连线收回可达范围，保留每个可达轴的补偿幅度。
    local dx, dy = x - base_x, y - base_y
    local dot = base_x * dx + base_y * dy
    local scale = available / (dot + math.sqrt(dot * dot + available * (dx * dx + dy * dy)))
    return base_x + dx * scale, base_y + dy * scale, limit
end

local function needs_pulse(value, threshold)
    return value ~= 0 and math.abs(value) < threshold
end

local function modulate(stick, axis, now_ms, target, threshold)
    if not needs_pulse(target, threshold) then
        stick[axis] = nil
        return target
    end

    local direction = target > 0 and 1 or -1
    local pulse = stick[axis]
    if not pulse or now_ms - pulse.last_ms > 100 then
        -- 起步立即补偿，第一个脉冲随后也会计入误差。
        pulse = { error = 0, on = true }
        stick[axis] = pulse
    elseif now_ms > pulse.last_ms then
        -- 按实际帧间隔累计目标与已输出的差，再量化下一帧。
        local elapsed = now_ms - pulse.last_ms
        pulse.error = pulse.error + (pulse.target - pulse.output) * elapsed
        pulse.on = direction * pulse.error + math.abs(target) * elapsed >= threshold * elapsed * 0.5
    end

    pulse.last_ms = now_ms
    pulse.target = target
    return pulse.on and direction * threshold or 0
end

local function compensate(id, state, config, curve, now_ms)
    local x, y = state.position[1], state.position[2]
    local length = math.sqrt(x * x + y * y)
    local target = length > 0 and curve(length) or 0
    local deadzone = config.game_deadzone / 100
    local axial = config.axial_deadzone

    if target <= 0 then
        pulses[id] = nil
        return 0, 0
    end

    if deadzone <= 0 then
        pulses[id] = nil
        return x, y
    end

    local request_x, request_y = target, 0
    if axial then
        local scale = target / length
        request_x, request_y = x * scale, y * scale
    end

    local limit = curve(1)
    local out_x, out_y
    local stick
    if config.rescale_model then
        pulses[id] = nil
        out_x = signed_threshold(request_x, deadzone) + request_x * (1 - deadzone)
        out_y = signed_threshold(request_y, deadzone) + request_y * (1 - deadzone)
    elseif limit < deadzone or (not needs_pulse(request_x, deadzone) and not needs_pulse(request_y, deadzone)) then
        pulses[id] = nil
        return x, y
    else
        stick = pulses[id]
        if not stick or stick.axial ~= axial then
            stick = { axial = axial }
            pulses[id] = stick
        end
        out_x = modulate(stick, "x", now_ms, request_x, deadzone)
        out_y = axial and modulate(stick, "y", now_ms, request_y, deadzone) or 0
    end

    local strength = math.min(out_x, limit)
    if axial then
        out_x, out_y, strength = limit_axes(out_x, out_y, limit, deadzone)
    end
    local amplitude = strength > 0 and inverse(curve, strength) or 0
    if stick then
        -- 回填限幅、反解后的曲线强度，下一帧以实际输出积分。
        local gain = strength > 0 and curve(amplitude) / strength or 0
        if stick.x then
            stick.x.output = out_x * gain
        end
        if stick.y then
            stick.y.output = out_y * gain
        end
    end

    if axial then
        local scale = strength > 0 and amplitude / strength or 0
        return out_x * scale, out_y * scale
    end
    local scale = amplitude / length
    return x * scale, y * scale
end

---@type PadNorm.InputPlugin
local plugin = {
    init = function(_, host)
        stick_curves = host.curves
        pulses = {}
    end,
    reset = function()
        pulses = {}
    end,
    process = function(input, now_ms)
        local output = { sticks = {} }
        for id in pairs(pulses) do
            if not input.controls.sticks[id] or not input.bindings[id] then
                pulses[id] = nil
            end
        end
        for id, state in pairs(input.controls.sticks) do
            local binding = input.bindings[id]
            local curve = stick_curves[id]
            if binding and curve then
                local x, y = compensate(id, state, binding.config, curve, now_ms)
                output.sticks[id] = { position = { x - state.position[1], y - state.position[2] } }
            end
        end
        return output
    end,
    shutdown = function()
        pulses = {}
    end,
}

return plugin
