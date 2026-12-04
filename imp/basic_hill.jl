using AbstractAlgebra
using Random

function create_hill(alphabet::String, K; K⁻¹ = nothing)
    chars = collect(alphabet)
    alphabet_size = length(chars)
    @assert allunique(chars) "O alfabeto não pode conter caracteres repetidos."
    Fₚ = GF(alphabet_size)

    if isnothing(K⁻¹)
        ok, K⁻¹_T = can_solve_with_solution(transpose(K), identity_matrix(Fₚ, ncols(K)); side = :right)
        @assert ok "A matriz Q não possui inversa à esquerda em Fₚ."
        K⁻¹ = transpose(K⁻¹_T)
    end
    char_to_idx = Dict(c => i - 1 for (i, c) in enumerate(chars))
    rng = RandomDevice()

    function char_to_elem(c::Char)
        idx = get(char_to_idx, c, nothing)
        isnothing(idx) && throw(ArgumentError("Caractere '$c' fora do alfabeto."))
        return Fₚ(idx)
    end

    function elem_to_char(x)::Char
        idx = Int(lift(x)) + 1
        return chars[idx]
    end

    function matrix_to_str(M)
        v = [M[i, j] for j in 1:ncols(M) for i in 1:nrows(M)]
        return String(map(elem_to_char, v))
    end

    function encrypt(msg::String)::String
        K_cols = ncols(K)

        digits = [char_to_elem(c) for c in msg]
        wid = cld(length(digits), K_cols)
        for _ in (length(digits) + 1):(K_cols * wid)
            push!(digits, Fₚ(rand(rng, 0:(alphabet_size - 1))))
        end
        digits_Fp = matrix(Fₚ, reshape(digits, K_cols, wid))
        M = K * digits_Fp
        return matrix_to_str(M)
    end

    function decrypt(msg::String)::String
        K_cols = ncols(K⁻¹)
        digits = [char_to_elem(c) for c in msg]
        digits_Fp = matrix(Fₚ, reshape(digits, K_cols, cld(length(digits), K_cols)))
        M = K⁻¹ * digits_Fp
        return matrix_to_str(M)
    end

    return encrypt, decrypt, Fₚ
end

nothing