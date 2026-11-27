include(joinpath(@__DIR__, "edited_hill.jl"))

function main()
    msg = [
        "There's something in the air
Burning ions in the oxygen are all aglow
A feeling everywhere
Premonitions of the storm that comes
But I won't go

I'm done running towards
The eyes of tornadoes
Pretending this is home

I breathe in the atmosphere
Let it wash over my fear
Of these heights as I transcend
And become whole again
I breathe in the atmosphere
Let it take me out of here
I won't live life in the rain
Waiting on the sky to change

",
        "Before the story begins, is it such a sin
For me to take what's mine, until the end of time?
We were more than friends, before the story ends
And I will take what's mine, create what God would never design
Our love had been so strong for far too long
I was weak with fear that somethin' would go wrong
Before the possibilities came true
I took all possibility from you
Almost laughed myself to tears
Conjuring her deepest fears
Must have stabbed her fifty fucking times
I can't believe it
Ripped her heart out right before her eyes
Eyes over easy, eat it, eat it, eat it",
        "We've seen the best and we've seen the worst
Yeah, we been blessed and we've been cursed
Your mommas know that I love you
Both, but they won't tell you that I tried
I try every day of my life

It's been a test to make it here, my hope has faded through the years
I've been holding on to prayer and I hope that someday soon
God sees my efforts and my pain
Shows me my efforts aren't in vain

I've played the part, and I've played the fool, and I been used
And I let them get the best of me, but it was all for you
For what it's worth I never meant you any pain
Just so you know I love you both just the same

We've seen the best and we've seen the worst
Yeah, we been blessed and we've been cursed
It's all been worth it, just to watch you grow boys
And I'll be a daddy till I die
When I die I'll keep the angels by your side

I've played the part, and I've played the fool, and I been used
And I let them get the best of me, but it was all for you
For what it's worth I never meant you any pain
Just so you know I love you both just the same

I've played the part, and I've played the fool, and I been used
And I let them get the best of me, but it was all for you
For what it's worth I never meant you any pain
Just so you know I love you both just the same, Sad",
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