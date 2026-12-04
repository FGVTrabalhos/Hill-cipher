include(joinpath(@__DIR__, "basic_hill.jl"))
include(joinpath(@__DIR__, "edited_hill.jl"))
using DelimitedFiles


function read_data(alphabet::String, file::String)
    Fₚ = GF(length(alphabet))
    open(file, "r") do io
        num = parse(Int, strip(readline(io)))
        blocos = split(strip(read(io, String)), r"\r?\n\r?\n")
    
        M1 = matrix(Fₚ, readdlm(IOBuffer(blocos[1]), Int))
        M2 = matrix(Fₚ, readdlm(IOBuffer(blocos[2]), Int))
        return num, M1, M2
    end
end

function simple_hill(alphabet::String, msg::Vector{String})
    _, _, P = read_data(alphabet, "imp/dados.txt")
    encrypt, decrypt, Fₚ = create_hill(alphabet, P)
    enc = encrypt.(msg)
    for i in enc
        println("criptografada: $(i)")
    end

    dec = decrypt.(enc)
    for i in dec
        println("descriptografada: $(i)")
    end
    nothing
end


function edit_hill(alphabet::String, msg::Vector{String})
    s, Q, P = read_data(alphabet, "imp/dados.txt")
    encrypt, _, _ = create_edited_hill(alphabet, s, Q, P)
    enc = encrypt.(msg)
    for i in enc
        println("criptografada: $(i)")
    end

    s, Q, P = read_data(alphabet,"imp/dados.txt")
    _, decrypt, _ = create_edited_hill(alphabet, s, Q, P)
    dec = decrypt.(enc)
    for i in dec
        println("descriptografada: $(i)")
    end
    nothing
end

alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz ,01?.'!\n"
msg = [
    "The bird of Hermes is my name, eating my wings to make me tame.",
    "Muito obrigado!"
]

alphabet_example = "01234"
msg_example = ["1204", "1243"]

alphabet_3 = "abcdefghijklmnopqrstuvwxyz ?!"
msg_3 = ["muito obrigado!!", "duvidas?"]


nothing