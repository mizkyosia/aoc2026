with Ada.Characters.Latin_1;
with Ada.Containers;
with Ada.Containers.Hashed_Maps;
with Ada.Containers.Vectors;

with Ada.Characters; use Ada.Characters;

package body Day_01 is

    function ID_Hash (Key : ID) return Ada.Containers.Hash_Type is
    begin
        return Ada.Containers.Hash_Type (abs Key);
    end ID_Hash;

    package Contraptions_Map is new
       Ada.Containers.Hashed_Maps (ID, AoC.Int, ID_Hash, "=");
    package Contraptions_Vector is new
       Ada.Containers.Vectors (Index_Type => Positive, Element_Type => Pair);

    function "<" (Left, Right : Pair) return Boolean is
    begin
        return Left.Value < Right.Value;
    end "<";

    package Contraptions_Sorting is new Contraptions_Vector.Generic_Sorting;

    function Solve (Input : String) return AoC.Solution is
        Contraptions : Contraptions_Vector.Vector;
        Map          : Contraptions_Map.Map;
        Inserted     : Boolean;
        Pos          : Contraptions_Map.Cursor;
    begin

        for I of AoC.Split (Input, [Latin_1.LF]) loop
            Map.Insert (ID'Value (I), 1, Pos, Inserted);
            if not Inserted then
                Map.Replace_Element (Pos, Contraptions_Map.Element (Pos) + 1);
            end if;
        end loop;

        Contraptions.Reserve_Capacity (Map.Length);
        for C in Map.Iterate loop
            Contraptions.Append
               (Pair'
                   (Key   => Contraptions_Map.Key (C),
                    Value => Contraptions_Map.Element (C)));
        end loop;

        Contraptions_Sorting.Sort (Contraptions);

        return
           AoC.Answer
              (Contraptions (Contraptions.Last_Index).Element.Key
               * Contraptions (Contraptions.Last_Index - 1).Element.Key
               * Contraptions (Contraptions.Last_Index - 2).Element.Key,
               Contraptions (1).Element.Key
               * Contraptions (2).Element.Key
               * Contraptions (3).Element.Key);
    end Solve;

end Day_01;
