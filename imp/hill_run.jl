include(joinpath(@__DIR__, "edited_hill.jl"))

const K = matrix(Fₚ,readdlm("imp/keymatrix.txt", Int))
ok, W_T = can_solve_with_solution(transpose(K), identity_matrix(Fₚ, ncols(K)); side = :right)
@assert ok "A matriz K não possui inversa à esquerda em Fₚ."

const K⁻¹ = transpose(W_T)

function main()
    Random.seed!(s)
    msg = "The bird of Hermes is my name, eating my wings to make me tame\n"
    msg2 = "This is a test, anything could happen"
    enc = sent_message(msg)
    enc2 = sent_message(msg2)
    println(enc, enc2)


    Random.seed!(s)
    dec = receive_message(enc)
    dec2 = receive_message(enc2)
    println(dec, dec2)
end


main()