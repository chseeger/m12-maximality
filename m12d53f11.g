LoadPackage("AtlasRep");;
LoadPackage("ClassicalMaximals");;

G := AtlasGroup("M12", Dimension, 53, Ring, GF(11));;
M := NaturalGModule(G, GF(11));;
Order(G.1); Order(G.2); Order(G.1 * G.2); # 2, 3, 11

forms := CM_ClassicalForms(G, GF(11));;
forms.formType; # "orthogonalcircle"

MA := GModuleByMats([G.1, G.1 * G.2^-1 * G.1], GF(11));;
iso := MTX.IsomorphismModules(M, MA);;
v := RootFFE(GF(11), DeterminantMat(iso), 53);;
iso := iso * (v^-1 * IdentityMat(53, GF(11)));;
FancySpinorNorm(forms.bilinearForm, GF(11), iso); # -1