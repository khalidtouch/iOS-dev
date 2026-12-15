import Playgrounds

func parsePositiveKobo(_ input: String) -> Int? {
    guard let amount = Int(input), amount > 0 else {
        return nil
    }
    
    return amount
}

func parsePositiveKobo2(_ input: String) -> Int? {
    if let amount = Int(input), amount > 0 {
        return amount
    } else {
        return nil
    }
}

func balanceMessage(for balanceInKobo: Int?) -> String {
    switch balanceInKobo {
    case .some(let amount):
        return "Balance: \(amount) kobo"
    case .none:
        return "Balance unavailable"
    }
}


#Playground {
    struct AirtimeDraft {
        var phoneNumber: String
        var amountInKobo: Int
    }

    var draft = AirtimeDraft(
        phoneNumber: "08163429553",
        amountInKobo: 500_000
    )

    let quotedDraft = draft
    draft.amountInKobo = 750_000

    print(quotedDraft.amountInKobo)
    print(draft.amountInKobo)
    
    
    let amountInKobo = 500_000
    let balance: Double = 500_000
    let convertedBalance = Double(amountInKobo)
    
    print(type(of: amountInKobo))
    print(type(of: balance))
    print(type(of: convertedBalance))
    
    let first = 5 / 2
    let second: Double = 5 / 2
    let third = Double(5 / 2)
    
    
    print(first)
    print(second)
    print(third)
    
    for input in ["500000", "hello", "0", "-100"] {
        if let amount = parsePositiveKobo2(input) {
            print("\(input) -> accepted \(amount) kobo")
        } else {
            print("\(input) -> invalid amount")
        }
    }
    
    
    
}




