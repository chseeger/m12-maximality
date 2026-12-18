// M12 < L(6,3) in dimension 15
g := ClassicalMaximals("L", 6, 3 : classes := {9}, all := false)[1];
IsAbsolutelyIrreducible(g); // true
ChiefFactors(g); // 2.M12
e := ExteriorSquare(GModule(g));
c := [m : m in CompositionFactors(e) | Dimension(m) eq 15][1];
G := MatrixGroup(c);
IsAbsolutelyIrreducible(G); // true
ChiefFactors(G); // M12