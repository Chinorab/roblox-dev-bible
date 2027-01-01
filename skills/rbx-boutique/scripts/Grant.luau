--!strict
-- Transformation pure d'un profil déjà chargé et validé, pas un gestionnaire ProcessReceipt.
type Profile = {coins: number, seen: {[string]: boolean}}
return function(profile: Profile, receiptId: string, units: number): Profile
    assert(receiptId ~= "" and units > 0 and units % 1 == 0)
    if profile.seen[receiptId] then return profile end
    local nextValue = table.clone(profile)
    nextValue.seen = table.clone(profile.seen)
    nextValue.seen[receiptId] = true
    nextValue.coins += units
    return nextValue
end
