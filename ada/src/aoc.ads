with Ada.Containers.Indefinite_Vectors;
with Ada.Strings.Unbounded;

package AoC is

   use Ada.Strings.Unbounded;

   type Solution is record
      Part_1 : Unbounded_String;
      Part_2 : Unbounded_String;
   end record;

   type Solver is not null access function (Input : String) return Solution;

   subtype Day_Number is Positive range 1 .. 12;

   --  Puzzle answers regularly overflow 32 bits
   subtype Int is Long_Long_Integer;

   --  Answer constructors
   function Answer (Part_1, Part_2 : String) return Solution;
   function Answer (Part_1, Part_2 : Int) return Solution;

   --  Like Int'Image, without the leading space
   function Img (Value : Int) return String;

   --  Whole file, with CRs and trailing newlines removed
   function Read_File (Path : String) return String;

   package String_Vectors is new Ada.Containers.Indefinite_Vectors
     (Index_Type => Positive, Element_Type => String);

   --  Separator must not be empty. Empty pieces are kept.
   function Split
     (Text : String; Separator : String) return String_Vectors.Vector
     with Pre => Separator'Length > 0;

   function Lines (Text : String) return String_Vectors.Vector;

end AoC;
