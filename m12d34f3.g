LoadPackage("AtlasRep");;
LoadPackage("ClassicalMaximals");;

G := AtlasGroup("M12", Dimension, 34, Ring, GF(3));;
M := NaturalGModule(G, GF(3));;
Order(G.1); Order(G.2); Order(G.1 * G.2); # 2, 3, 11

forms := CM_ClassicalForms(G, GF(3));;
forms.formType; # "orthogonalminus"

MA := GModuleByMats([G.1, G.1 * G.2^-1 * G.1], GF(3));;
iso := MTX.IsomorphismModules(M, MA);;
DeterminantMat(iso); # Z(3)