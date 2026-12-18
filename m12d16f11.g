LoadPackage("AtlasRep");;
LoadPackage("ClassicalMaximals");;

G := AtlasGroup("M12", Dimension, 16, Ring, GF(11));;
M := NaturalGModule(G, GF(11));;
Order(G.1); Order(G.2); Order(G.1 * G.2); # 2, 3, 11

forms := CM_ClassicalForms(G, GF(11));;
forms.formType; # "orthogonalplus"

MA := GModuleByMats([G.1, G.1 * G.2^-1 * G.1], GF(11));;
iso := MTX.IsomorphismModules(M, MA);;
det := DeterminantMat(iso); # Z(11)
RootFFE(GF(11), det, 16); # fail