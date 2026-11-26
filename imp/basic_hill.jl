using AbstractAlgebra
using DelimitedFiles
using Random


const ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz ,01?.'!\n"
const ALPHABET_SIZE = length(ALPHABET)


const Fₚ = GF(ALPHABET_SIZE)


function char_to_elem(c::Char)
    idx = findfirst(==(c), ALPHABET)
    isnothing(idx) && throw(ArgumentError("Caractere '$c' fora do alfabeto."))
    return Fₚ(idx - 1)
end


function elem_to_char(x)::Char
    idx = Int(lift(x)) + 1
    return ALPHABET[idx]
end


function encript(msg::String, K)::String
    K_cols = ncols(K)
    rng = RandomDevice()

    digits = [char_to_elem(c) for c in msg]
    wid = cld(length(msg), K_cols)
    for _ in (length(digits) + 1):(K_cols * wid)
        push!(digits, Fₚ(rand(rng, 0:(ALPHABET_SIZE-1))))
    end
    digits_Fp = matrix(Fₚ, reshape(digits, K_cols, wid))
    M = K * digits_Fp
    v = [M[i, j] for j in 1:ncols(M) for i in 1:nrows(M)]
    return String(map(elem_to_char, v))
end


function decript(msg::String, K⁻¹)::String
    K_cols = ncols(K⁻¹)
    digits = [char_to_elem(c) for c in msg]
    digits_Fp = matrix(Fₚ, reshape(digits, K_cols, cld( length(msg), K_cols ) ))
    M = K⁻¹ * digits_Fp
    v = [M[i, j] for j in 1:ncols(M) for i in 1:nrows(M)]
    return String(map(elem_to_char, v))
end