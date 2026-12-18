# Fusions of the p-regular classes (p = 0: ordinary tables)
Fusions := function(cth, ctg, p)
    local mh, mg;
    if p = 0 then
        return [cth, ctg, PossibleClassFusions(cth, ctg)];
    fi;
    mh := cth mod p;
    mg := ctg mod p;
    return [mh, mg, List(PossibleClassFusions(cth, ctg),
        fus -> List(GetFusionMap(mh, cth),
            i -> Position(GetFusionMap(mg, ctg), fus[i])))];
end;

# characters restricting irreducibly for some possible fusion
FusionPos := function(cth, ctg, p)
    local t;
    t := Fusions(cth, ctg, p);
    return Filtered(Irr(t[2]),
        chi -> chi[1] > 1 and ForAny(t[3], f -> chi{f} in Irr(t[1])));
end;

# characters restricting irreducibly for all possible fusions
FusionAll := function(cth, ctg, p)
    local t;
    t := Fusions(cth, ctg, p);
    return Filtered(Irr(t[2]),
        chi -> chi[1] > 1 and ForAll(t[3], f -> chi{f} in Irr(t[1])));
end;

m12 := CharacterTable("M12");;
a12 := CharacterTable("A12");;
for p in [0, 2, 3, 5, 11] do
    Print(p, ": ", List(FusionPos(m12, a12, p), chi -> chi[1]), " ",
          List(FusionAll(m12, a12, p), chi -> chi[1]), "\n");
od;

a13 := CharacterTable("A13");;
for p in [11, 13] do
    Print(p, ": ", List(FusionAll(m12, a13, p), chi -> chi[1]), "\n");
od;

Print(List(FusionAll(m12, CharacterTable("M24"), 7), chi -> chi[1]), "\n");