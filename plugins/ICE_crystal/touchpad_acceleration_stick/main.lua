local sample_min_ms = 12
local sample_max_ms = 50
local min_speed = 0.12
local velocity_smoothing_seconds = 0.024
local acceleration_smoothing_seconds = 0.016

---@type PadNorm.OutputFrame
local empty_output = {}

---@type number
local full_scale_acceleration
local sample
local output = empty_output

local function clear_motion()
    sample = nil
    output = empty_output
end

---@param contact PadNorm.TouchpadContact
---@param index integer
---@param region number
---@param now_ms integer
local function start_sample(contact, index, region, now_ms)
    sample = {
        id = contact.id, index = index, region = region,
        x = contact.x, y = contact.y, time_ms = now_ms, dt = 0,
        vx = 0, vy = 0, ax = 0, ay = 0,
    }
    output = empty_output
    return output
end

---@type PadNorm.InputPlugin
local plugin = {
    init = function(_, host)
        full_scale_acceleration = host.config.full_scale_acceleration --[[@as number]]
        clear_motion()
    end,

    reset = clear_motion,

    process = function(input, now_ms)
        local stick = input.controls.sticks.stick
        local config = stick and stick.config
        local index = config and config.touchpad --[[@as integer?]]
        local region = config and config.region --[[@as number?]]
        local pad = index and input.raw.touchpads[index]
        local contact
        if pad and region then
            for slot = 1, pad.fingers do
                local point = pad.contacts[slot]
                if point and (region == 0 or (point.x < 0.5) == (region < 0)) then
                    contact = point
                    break
                end
            end
        end
        if not contact or not region or not index then
            clear_motion()
            return empty_output
        end

        if not sample or sample.id ~= contact.id or sample.index ~= index or sample.region ~= region
            or now_ms - sample.time_ms > sample_max_ms then
            return start_sample(contact, index, region, now_ms)
        end
        local elapsed_ms = now_ms - sample.time_ms
        if elapsed_ms < sample_min_ms then
            return output
        end

        local dt = elapsed_ms / 1000
        local dx, dy = contact.x - sample.x, sample.y - contact.y
        local distance = math.sqrt(dx * dx + dy * dy)
        -- 同一触点报告异常跳变时也重新取样。
        if distance > 0.10 + 12 * dt then
            return start_sample(contact, index, region, now_ms)
        end

        -- 先平滑速度，减少坐标抖动经差分放大，同时让摇杆方向跟随平滑后的速度。
        local velocity_dt = sample.dt > 0 and (sample.dt + dt) / 2 or dt
        local velocity_alpha = 1 - math.exp(-velocity_dt / velocity_smoothing_seconds)
        local vx = sample.vx + velocity_alpha * (dx / dt - sample.vx)
        local vy = sample.vy + velocity_alpha * (dy / dt - sample.vy)
        local acceleration_alpha = 1 - math.exp(-velocity_dt / acceleration_smoothing_seconds)
        local ax = sample.ax + acceleration_alpha * ((vx - sample.vx) / velocity_dt - sample.ax)
        local ay = sample.ay + acceleration_alpha * ((vy - sample.vy) / velocity_dt - sample.ay)

        local speed = math.sqrt(vx * vx + vy * vy)
        output = empty_output
        if speed > min_speed then
            -- 接近停住时逐渐减小幅度，避免在速度门槛附近反复跳变。
            local motion = math.min((speed - min_speed) / min_speed, 1)
            local acceleration = math.sqrt(ax * ax + ay * ay)
            local scale = math.min(acceleration / full_scale_acceleration, 1) * motion / speed
            output = {
                sticks = { stick = { mix = "add", position = { vx * scale, vy * scale } } },
            }
        end

        sample.x, sample.y, sample.time_ms, sample.dt = contact.x, contact.y, now_ms, dt
        sample.vx, sample.vy, sample.ax, sample.ay = vx, vy, ax, ay
        return output
    end,

    shutdown = clear_motion,
}

return plugin
