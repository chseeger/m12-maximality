G := QuasisimpleMatrixGroup("M12", 54, 0);
M := GModule(G);
A := ActionGenerator(M, 1);
B := ActionGenerator(M, 2);
Order(A), Order(B), IsScalar(B^3), Order(A*B); // 2, 3, true, 11

// invariant form
D := GModule(G, [Transpose(A^-1), Transpose(B^-1)]); // dual module
h := GHom(M, D);
Factorisation(Determinant(h.1)); // [<2, 10>, <5, 11>, <11, 1>]
hh := Matrix(Rationals(), h.1);
LCM({Denominator(x) : x in Eltseq(hh)}); // 1
LCM({Denominator(x) : x in Eltseq(hh^-1)}); // 110

// outer automorphism
AM := GModule(G, [A, A*B^-1*A]);
ha := GHom(M, AM);
Factorisation(Determinant(ha.1)); // [<-5, 27>]
ha.1 * h.1 * Transpose(ha.1) eq 5 * h.1; // true

// work in K = Q(sqrt{5})
P<x> := PolynomialRing(Rationals());
K<w> := NumberField(x^2-5);
A := MatrixAlgebra(K,54);
V := RSpace(K,54);
form := A!(h.1);
mat := A!(ha.1)/(w);
mat * form * Transpose(mat) eq form; // true
Determinant(mat); // -1