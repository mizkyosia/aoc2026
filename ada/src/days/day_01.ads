with AoC;

package Day_01 is

    subtype ID is AoC.Int range 0 .. 999;

    type Pair is record
        Key   : ID;
        Value : AoC.Int;
    end record;

    function Solve (Input : String) return AoC.Solution;

end Day_01;
