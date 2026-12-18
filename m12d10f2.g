LoadPackage("AtlasRep");;
LoadPackage("ClassicalMaximals");;

G := AtlasGroup("M12", Dimension, 10, Ring, GF(2));;
M := NaturalGModule(G, GF(2));;
Order(G.1); Order(G.2); Order(G.1 * G.2); # 2, 3, 11

forms := CM_ClassicalForms(G, GF(2));;
forms.formType; # "orthogonalminus"

# M^alpha for the outer automorphism alpha: a -> a, b -> a b^-1 a
MA := GModuleByMats([G.1, G.1 * G.2^-1 * G.1], GF(2));;
iso := MTX.IsomorphismModules(M, MA);;
DeterminantMat(iso); # Z(2)^0
FancySpinorNorm(forms.bilinearForm, GF(2), iso); # -1