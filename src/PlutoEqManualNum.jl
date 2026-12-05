module PlutoEqManualNum
using HypertextLiteral
using Markdown

export tex, ref, reset_eqs!, table_of_equations, @L_str

const eq_manual_dict = Dict{String, Tuple{Any, String}}()
const eq_manual_order = String[]

macro L_str(s)
s
end

function track_manual_order!(label)
    if !haskey(eq_manual_dict, label)
        push!(eq_manual_order, label)
    end
end

function tex(latex_string, label, manual_num, desc="")
    track_manual_order!(label)
    eq_manual_dict[label] = (manual_num, desc)

    d = "\$\$"
    @htl """
    <div id=$(label) style="display: flex; align-items: center; width: 100%; margin: 1em 0;">
    <div style="flex-grow: 1; text-align: center;">
    <span class="tex">
    $(d) \\displaystyle $(latex_string) $(d)
    </span>
    </div>
    <div style="min-width: 50px; text-align: right; font-weight: bold;">
    ($(manual_num))
    </div>
    </div>
    """
end

function ref(label)
    num = haskey(eq_manual_dict, label) ? eq_manual_dict[label][1] : "?"
    @htl "<a href='#$(label)' style='text-decoration: none; font-weight: bold;'>($(num))</a>"
end

function _eq_labels(lang::Symbol)
    if lang === :hu || lang === :hun
        return (heading="Egyenletjegyzék", eq_word="Egyenlet", empty_msg="*Még nincsenek egyenletek.*")
        elseif lang === :en || lang === :eng
        return (heading="List of Equations", eq_word="Equation", empty_msg="*No equations yet.*")
    else
        throw(ArgumentError("Unsupported language: :$lang. Use :hu or :en."))
    end
end

_eq_labels(lang::AbstractString) = _eq_labels(Symbol(lowercase(lang)))

function table_of_equations(lang = :hu)
    labels = _eq_labels(lang)

    if isempty(eq_manual_order)
        return Markdown.parse(labels.empty_msg)
    end

    links = map(eq_manual_order) do label
        num, desc = eq_manual_dict[label]
        desc_text = isempty(desc) ? "" : " – $desc"

        @htl("""
             <li style="margin-bottom: 0.4em;">
             <a href='#$(label)' style='text-decoration: none;'>
             $(labels.eq_word) ($(num)): <code style='font-style: italic;'>$(label)</code>$(desc_text)
             </a>
             </li>
             """)
    end

    @htl """
    <div style="background: #f9f9f9; padding: 1.2em; border-radius: 8px; border: 1px solid #ddd; max-width: 700px;">
    <h3 style="margin-top: 0; margin-bottom: 0.8em;">$(labels.heading)</h3>
    <ul style="list-style: square; padding-left: 1.2em; margin-bottom: 0;">
    $(links)
    </ul>
    </div>
    """
end

function reset_eqs!()
    empty!(eq_manual_dict)
    empty!(eq_manual_order)
    "Kézi számláló és sorrend törölve!"
end
end
