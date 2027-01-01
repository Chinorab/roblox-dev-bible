--!strict
-- Cible extérieure à la chaîne pilotée. Appeler Destroy sur le résultat au déséquipement.
return function(humanoid: Humanoid, target: Attachment): IKControl
    assert(humanoid.RigType == Enum.HumanoidRigType.R15)
    local rig = assert(humanoid.Parent)
    local upper = assert(rig:FindFirstChild("LeftUpperArm"))
    local hand = assert(rig:FindFirstChild("LeftHand"))
    assert(upper:IsA("BasePart") and hand:IsA("BasePart"))
    local control = Instance.new("IKControl")
    control.Name = "LeftGrip"
    control.Type = Enum.IKControlType.Position
    control.ChainRoot = upper
    control.EndEffector = hand
    control.Target = target
    control.Weight = 1
    control.Parent = humanoid
    return control
end
