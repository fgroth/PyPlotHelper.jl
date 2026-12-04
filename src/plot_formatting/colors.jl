
global dark_mode_default_color_cycle = ["red", "green", "turquoise", "blue", "purple", "magenta", "white", "gray"]
global light_mode_default_color_cycle = ["red", "green", "turquoise", "blue", "purple", "magenta", "black", "gray"]

global dark_mode_color_cycle = deepcopy(dark_mode_default_color_cycle)
global light_mode_color_cycle = deepcopy(light_mode_default_color_cycle)

"""
    set_color_cycle(new_color_cycle::Vector)

Adjust the color cycle variable. Also see [`reset_color_cycle`](@ref).
"""
function set_color_cycle(new_color_cycle::Vector)
    if dark_mode_active
        global dark_mode_color_cycle = deepcopy(new_color_cycle)
    else
        global light_mode_color_cycle = deepcopy(new_color_cycle)
    end
end
"""
    reset_color_cycle()

Reset the color cycle variable to the default value.
"""
function reset_color_cycle()
    global dark_mode_color_cycle = deepcopy(dark_mode_default_color_cycle)
    global light_mode_color_cycle = deepcopy(light_mode_default_color_cycle)
end

"""
    append_to_color_cycle(new_color)

Add color to the end of the (active) color cycle
"""
function append_to_color_cycle(new_color)
    if dark_mode_active
        append!(dark_mode_color_cycle, [new_color])
    else
        append!(light_mode_color_cycle, [new_color])
    end
end

"""
    get_color(i::Int64=1)

returns a color at position i of commonly used color cycle.
"""
function get_color(i::Int64=1)
    if dark_mode_active
        color_cycle = dark_mode_color_cycle
    else
        color_cycle = light_mode_color_cycle
    end
    
    return color_cycle[mod(i-1,length(color_cycle))+1] # repeat for numbers outside length
end

"""
    get_color_iteration(i::Int64=1)

Get the number of iteration of colorcycle.
"""
function get_color_iteration(i::Int64=1)
    color_cycle_length = 8
    return floor(Int64, (i-1)/color_cycle_length)+1
end

"""
    get_colormap(quantity::String="rho")

returns a colormap typically used for the quantity
"""
function get_colormap(quantity::String="rho")
    # also see https://matplotlib.org/stable/users/explain/colors/colormaps.html
    if lowercase(quantity) in ["rho", "density", "gas_density"]
        return "inferno" #"plasma"
    elseif lowercase(quantity) in ["t(u)","t","temp"]
        return "inferno"
    elseif lowercase(quantity) in ["dm"]
        return "cividis"
    elseif lowercase(quantity) in ["stars"]
        return "gray"
    elseif lowercase(quantity) in ["z", "metallicity", "metals"]
        return "viridis"
    elseif startswith(uppercase(quantity),"X-RAY")
        return "afmhot"
    elseif contains(quantity,"SZ")
        if startswith(quantity,"unsharp-masked") || contains(quantity,"kSZ")
            return "twilight_shifted"
        else # tSZ
            return "inferno"
        end
    elseif lowercase(quantity) in ["b", "bx", "by", "bz", "bfld", "bfldx", "bfldy", "bfldz"]
        # diverging colormap
        return "twilight_shifted"
    elseif lowercase(quantity) == "pb"
        return "inferno"
    elseif startswith(uppercase(quantity),"V")
        if endswith(uppercase(quantity),"ABS")
            # absolve velocity, choose perceptually uniform colormap
            return "magma"
        else
            # with negative values as well, choose diverging colormap
            return "RdBu"
        end
    elseif contains(uppercase(quantity),"VEL")
        if startswith(quantity,"dispersion")
            return "magma"
        else
            return "RdBu"
        end
    elseif lowercase(quantity) == "divb"
        # diverging colormap
        return "seismic" # maybe not perfect, as this is not symmetric
    else
        error("quantity="*quantity*" value not allowed")
    end
end

"""
    main_color()

Return `"white"` for dark-mode, `"black"` for light-mode.
"""
function main_color()
    if dark_mode_active
        return "white"
    else
        return "black"
    end
end

"""
    background_color()

Return `"black"` for dark-mode, `"white"` for light-mode.
"""
function background_color()
    if dark_mode_active
        return "black"
    else
        return "white"
    end
end
