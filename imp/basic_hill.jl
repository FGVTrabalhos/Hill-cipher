using AbstractAlgebra
using DelimitedFiles

const ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz01,!?.- \n"
const ALPHABET_SIZE = length(ALPHABET)

const Fₚ = GF(ALPHABET_SIZE)
const K = matrix(Fₚ,readdlm("imp/keymatrix.txt", Int))
ok, W_T = can_solve_with_solution(transpose(K), identity_matrix(Fₚ, ncols(K)); side = :right)
@assert ok "A matriz K não possui inversa à esquerda em Fₚ."

const K⁻¹ = transpose(W_T)
const K_cols = ncols(K)
const K_rows = nrows(K)


function char_to_elem(c::Char)
    idx = findfirst(==(c), ALPHABET)
    isnothing(idx) && throw(ArgumentError("Caractere '$c' fora do alfabeto."))
    return Fₚ(idx - 1) # Mapeia para elementos de 0 a 30 em Fₚ
end


function elem_to_char(x)::Char
    # lift(ZZ, x) extrai o inteiro (BigInt) correspondente ao elemento do corpo finito
    idx = Int(lift(x)) + 1
    return ALPHABET[idx]
end


function encript(msg::String)::String
    digits = [char_to_elem(c) for c in msg]
    wid = cld( length(msg), K_cols )
    for _ in (length(digits) + 1):(K_cols * wid)
        push!(digits, Fₚ(rand(0:(ALPHABET_SIZE-1))))
    end
    digits_Fp = matrix(Fₚ, reshape(digits, K_cols, wid))
    M = K * digits_Fp
    v = [M[i, j] for j in 1:ncols(M) for i in 1:nrows(M)]
    return String(map(elem_to_char, v))
end


function decript(msg::String)::String
    digits = [char_to_elem(c) for c in msg]
    digits_Fp = matrix(Fₚ, reshape(digits, K_rows, cld( length(msg), K_rows ) ))
    M = K⁻¹ * digits_Fp
    v = [M[i, j] for j in 1:ncols(M) for i in 1:nrows(M)]
    return String(map(elem_to_char, v))
end


function main()
    msg = "The bird of Hermes is my name, eating my wings to make me tame"

    c_msg = encript(msg)
    println("Mensagem criptografada: $(c_msg)")
    print("Mensagem decriptografada: $(decript(c_msg))")
end


main()