include(joinpath(@__DIR__, "edited_hill.jl"))
using DelimitedFiles


function read_data(alphabet)
    Fₚ = GF(length(alphabet))
    open("imp/dados.txt", "r") do io
        num = parse(Int, strip(readline(io)))
        blocos = split(strip(read(io, String)), r"\r?\n\r?\n")
    
        M1 = matrix(Fₚ, readdlm(IOBuffer(blocos[1]), Int))
        M2 = matrix(Fₚ, readdlm(IOBuffer(blocos[2]), Int))
        return num, M1, M2
    end
end


function main()
    alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz ,01?.'!\n"
    msg = [
        #"There's something in the air\nBurning ions in the oxygen are all aglow\nA feeling everywhere\nPremonitions of the storm that comes\nBut I won't go",
        #"Before the story begins, is it such a sin\nFor me to take what's mine, until the end of time?\nWe were more than friends, before the story ends\nAnd I will take what's mine, create what God would never design\nOur love had been so strong for far too long",
        #"We've seen the best and we've seen the worst\nYeah, we been blessed and we've been cursed\nYour mommas know that I love you\nBoth, but they won't tell you that I tried\nI try every day of my life\nIt's been a test to make it here, my hope has faded through the years\nI've been holding on to prayer and I hope that someday soon\nGod sees my efforts and my pain\nShows me my efforts aren't in vain",
        "The bird of Hermes is my name, eating my wings to make me tame.",
        "This is a test, anything could happen.",
        "Cause you are the teacher\nShine like a sapphire to guide us\nWisdom is just in your nature\nFighting for justice\nYou take us higher."
    ]
    s, Q, P = read_data(alphabet)
    encrypt, _, _ = create_edited_hill(alphabet, s, Q, P)

    enc = encrypt.(msg)
    for i in enc
        println("criptografada: $(i)")
    end


    _, decrypt, _ = create_edited_hill(alphabet, s, Q, P)
    dec = decrypt.(enc)
    for i in dec
        println("decriptografada: $(i)")
    end
end


main()