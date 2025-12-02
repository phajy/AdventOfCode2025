# Load the input file
input_file = joinpath(@__DIR__, "dec01-part1-input.txt")
lines = readlines(input_file)

dial = 50
zero_count = 0
for line ∈ lines
    direction = line[1]
    amount = parse(Int, line[2:end])
    sign = direction == 'L' ? -1 : 1
    dial += sign * amount
    dial = mod(dial, 100)
    if dial == 0
        zero_count += 1
    end
end

println("Number of times dial returned to 0: ", zero_count)
