G := QuasisimpleMatrixGroup("M12", 45, 0);
M := GModule(G);
A := ActionGenerator(M, 1);
B := ActionGenerator(M, 2);
Order(A), Order(B), IsScalar(B^3), Order(A*B); // 2, 3, true, 11

// no denominators in the generators
LCM({Denominator(x) : x in Eltseq(A)}); // 1
LCM({Denominator(x) : x in Eltseq(B)}); // 1

// invariant form
D := GModule(G, [Transpose(A^-1), Transpose(B^-1)]); // dual module
h := GHom(M, D);
Factorisation(Determinant(h.1)); // [<2, 2>, <11, 16>]

// outer automorphism
AM := GModule(G, [A, A*B^-1*A]);
ha := GHom(M, AM);
Determinant(ha.1); // 1

K := Rationals();
R := MatrixAlgebra(K, 45);
V := RSpace(K, 45);
form := R!(h.1);
mat := R!(ha.1);
Determinant(mat) eq 1 and mat*form*Transpose(mat) eq form; // true

// spinor norm
amat := mat^0 - mat;
ns := Nullspace(amat);
C := Matrix(Basis(Complement(V, ns)));
d := Determinant(C*form*Transpose(amat)*Transpose(C));
d; // 1247178944 = 2^6 * 11^7
IsSquare(11*d); // true