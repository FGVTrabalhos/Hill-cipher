#include(joinpath(@__DIR__, "basic_hill.jl"))
include(joinpath(@__DIR__, "edited_hill.jl"))

const K = matrix(Fₚ,readdlm("imp/keymatrix.txt", Int))
ok, W_T = can_solve_with_solution(transpose(K), identity_matrix(Fₚ, ncols(K)); side = :right)
@assert ok "A matriz K não possui inversa à esquerda em Fₚ."

const K⁻¹ = transpose(W_T)

function main()
    msg = "The bird of Hermes is my name, eating my wings to make me tame"
    enc = "fUy FigX.EhARMCGxJcNl d?FAZogQhKncs0ENGRYzTNDxTRdeR?AWMIYfRoODJK.jdmGKtqreMhU.uNafP.InzUPo1LGQzhRNzavFuljj,!zqKdzf?krxzLUsmh"
    receive_message(enc)
    #sent_message(msg)
end


main()