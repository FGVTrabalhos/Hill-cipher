include(joinpath(@__DIR__, "basic_hill.jl"))

function create_edited_hill(alphabet::String, s, Q, P)
    chars = collect(alphabet)
    @assert allunique(chars) "O alfabeto não pode conter caracteres repetidos."
    Fₚ = GF(length(chars))

    ok, Q⁻¹_T = can_solve_with_solution(transpose(Q), identity_matrix(Fₚ, ncols(Q)); side = :right)
    @assert ok "A matriz Q não possui inversa à esquerda em Fₚ."
    Q⁻¹ = transpose(Q⁻¹_T)

    ok, P⁻¹_T = can_solve_with_solution(transpose(P), identity_matrix(Fₚ, ncols(P)); side = :right)
    @assert ok "A matriz P não possui inversa à esquerda em Fₚ."
    P⁻¹ = transpose(P⁻¹_T)

    k = ncols(Q)
    @assert k == nrows(P) "As dimensões internas de Q e P são incompatíveis."

    rng_fn = Random.Xoshiro(s)

    function newer(Q, P, Q⁻¹, P⁻¹, Fₚ)
        ALPHABET_SIZE = Int(order(Fₚ))
        
        diag_vals = Fₚ.(rand(rng_fn, 1:(ALPHABET_SIZE - 1), k))
        inv_diag_vals = inv.(diag_vals)

        L = diagonal_matrix(diag_vals)
        L⁻¹ = diagonal_matrix(inv_diag_vals)

        return (Q * L * P), (P⁻¹ * L⁻¹ * Q⁻¹)
    end

    function edited_encrypt(msg::String)::String
        n = ncols(P)
        chunk_size = (n - 1) * n
        @assert chunk_size > 0 "P precisa ter pelo menos 2 colunas."

        chars = collect(msg)
        out = IOBuffer()

        for i in 1:chunk_size:length(chars)
            K, _ = newer(Q, P, Q⁻¹, P⁻¹, Fₚ)
            submsg = String(chars[i:min(i + chunk_size - 1, end)])
            encrypt, _, _ = create_hill(alphabet, K)
            write(out, encrypt(submsg))
        end

        return String(take!(out))
    end


    function edited_decrypt(enc::String)::String
        n = ncols(P)
        m = nrows(Q)
        enc_chunk_size = (n - 1) * m
        @assert enc_chunk_size > 0 "Q e P devem ter dimensões compatíveis."

        chars = collect(enc)
        out = IOBuffer()

        for i in 1:enc_chunk_size:length(chars)
            _, K⁻¹ = newer(Q, P, Q⁻¹, P⁻¹, Fₚ)
            subenc = String(chars[i:min(i + enc_chunk_size - 1, end)])
            _, decrypt, _ = create_hill(alphabet, identity_matrix(Fₚ, 1); K⁻¹ = K⁻¹)
            write(out, decrypt(subenc))
        end

        return String(take!(out))
    end

    return edited_encrypt, edited_decrypt, Fₚ
end

nothing