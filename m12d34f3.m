// M12 < L(6,3) in dimension 34
g := ClassicalMaximals("L", 6, 3 : classes := {9}, all := false)[1];
IsAbsolutelyIrreducible(g); // true
ChiefFactors(g); // 2.M12
m := GModule(g);
e := TensorProduct(m, Dual(m));
c := [x : x in CompositionFactors(e) | Dimension(x) eq 34][1];
G := MatrixGroup(c);
IsAbsolutelyIrreducible(G); // true
ChiefFactors(G); // M12
ClassicalForms(G)`formType; // orthogonalminus

// L(6,3) < OmegaMinus(34,3)
m2 := GModule(SL(6, 3));
e2 := TensorProduct(m2, Dual(m2));
c2 := [x : x in CompositionFactors(e2) | Dimension(x) eq 34][1];
G2 := MatrixGroup(c2);
IsAbsolutelyIrreducible(G2); // true
ClassicalForms(G2)`formType; // orthogonalminus
#G2; // 21032402889738240