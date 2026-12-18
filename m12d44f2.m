// M12 < OmegaMinus(10,2) in dimension 44
g := OmegaMinus(10, 2);
sub := Subgroups(g : IsPerfect := true, OrderEqual := 95040);
h := sub[1]`subgroup;
IsAbsolutelyIrreducible(h); // true
ChiefFactors(h); // M12
e := ExteriorSquare(GModule(h));
c := [m : m in CompositionFactors(e) | Dimension(m) eq 44][1];
H := MatrixGroup(c);
IsAbsolutelyIrreducible(H); // true
ChiefFactors(H); // M12
ClassicalForms(H)`formType; // orthogonalminus

// GOMinus(10,2) = OmegaMinus(10,2).2 < OmegaMinus(44,2)
e2 := ExteriorSquare(GModule(GOMinus(10, 2)));
c2 := [m : m in CompositionFactors(e2) | Dimension(m) eq 44][1];
H2 := MatrixGroup(c2);
IsAbsolutelyIrreducible(H2); // true
#H2; // 50030759116800
isf, form, type := SymmetricBilinearForm(H2);
isf, type; // true, orthogonalminus
Order(H2.1), Order(H2.2), Order(H2.3); // 3, 12, 2
SpinorNorm(GL(44, 2)!(H2.3), form); // quasideterminant 0 from (0, 1)