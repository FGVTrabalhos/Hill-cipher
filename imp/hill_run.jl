include(joinpath(@__DIR__, "edited_hill.jl"))

function main()
    msg = [
        "The bird of Hermes is my name, eating my wings to make me tame",
        "This is a test, anything could happen",
        "Cause you are the teacher\nShine like a sapphire to guide us\nWisdom is just in your nature\nFighting for justice\nYou take us higher"
    ]

    Random.seed!(RNG_GLOBAL, s)
    enc = sent_message.(msg)
    for i in enc
        println("criptografada: $(i)")
    end

    Random.seed!(RNG_GLOBAL, s)
    dec = receive_message.(enc)
    for i in dec
        println("decriptografada: $(i)")
    end
end


main()