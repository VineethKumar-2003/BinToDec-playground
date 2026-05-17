import Cocoa

func binaryToDecimal(_ binary: String) -> Int? {
    var result = 0
    
    for char in binary {
        guard let digit = char.wholeNumberValue, digit == 0 || digit == 1 else {
            return nil
        }
        
        result = result * 2 + digit
    }
    
    return result
}


if let value = binaryToDecimal("1011") {
    print(value)
} else {
    print("Invalid binary number")
}
