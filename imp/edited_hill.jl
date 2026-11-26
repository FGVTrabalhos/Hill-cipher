include(joinpath(@__DIR__, "basic_hill.jl"))
using Random

function read_data()
    open("imp/dados.txt", "r") do io
        num = parse(Int, strip(readline(io)))
        blocos = split(strip(read(io, String)), r"\r?\n\r?\n")
    
        M1 = matrix(Fₚ,readdlm(IOBuffer(blocos[1]), Int))
        M2 = matrix(Fₚ,readdlm(IOBuffer(blocos[2]), Int))
        return num, M1, M2
    end
end

const s, Q, P = read_data()
ok, Q⁻¹_T = can_solve_with_solution(transpose(Q), identity_matrix(Fₚ, ncols(Q)); side = :right)
@assert ok "A matriz Q não possui inversa à esquerda em Fₚ."
const Q⁻¹ = transpose(Q⁻¹_T)

ok, P⁻¹_T = can_solve_with_solution(transpose(P), identity_matrix(Fₚ, ncols(P)); side = :right)
@assert ok "A matriz P não possui inversa à esquerda em Fₚ."
const P⁻¹ = transpose(P⁻¹_T)

Random.seed!(s)

function newer(Q, P, Q⁻¹, P⁻¹, Fₚ)
    ALPHABET_SIZE = Int(order(Fₚ))
    k = ncols(Q)
    @assert k == nrows(P) "As dimensões internas de Q e P são incompatíveis."

    nova_seed = rand(UInt64)
    Random.seed!(nova_seed)

    # 1:(ALPHABET_SIZE - 1) evita zeros em Fₚ para que L seja sempre invertível
    diag_vals = Fₚ.(rand(1:(ALPHABET_SIZE - 1), k))
    inv_diag_vals = inv.(diag_vals)

    L = diagonal_matrix(diag_vals)
    L⁻¹ = diagonal_matrix(inv_diag_vals)

    K = Q * L * P
    K⁻¹ = P⁻¹ * L⁻¹ * Q⁻¹
    return K, K⁻¹
end


function sent_message(msg::String)::String
    n = ncols(P)
    chunk_size = (n - 1) * n
    @assert chunk_size > 0 "P precisa ter pelo menos 2 colunas."

    chars = collect(msg)
    out = IOBuffer()

    for i in 1:chunk_size:length(chars)
        K, _ = newer(Q, P, Q⁻¹, P⁻¹, Fₚ)
        submsg = String(chars[i:min(i + chunk_size - 1, end)])
        write(out, encript(submsg, K))
    end

    return String(take!(out))
end


function receive_message(enc::String)::String
    n = ncols(P)
    m = nrows(Q) # Cada bloco claro de tamanho n gera um bloco cifrado de tamanho m
    enc_chunk_size = (n - 1) * m
    @assert enc_chunk_size > 0 "Q e P devem ter dimensões compatíveis."

    chars = collect(enc)
    out = IOBuffer()

    for i in 1:enc_chunk_size:length(chars)
        _, K⁻¹ = newer(Q, P, Q⁻¹, P⁻¹, Fₚ)
        subenc = String(chars[i:min(i + enc_chunk_size - 1, end)])
        write(out, decript(subenc, K⁻¹))
    end

    return String(take!(out))
end