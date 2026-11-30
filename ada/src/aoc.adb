with Ada.Characters.Latin_1;
with Ada.Directories;
with Ada.Streams.Stream_IO;
with Ada.Strings.Fixed;

package body AoC is

    package Latin_1 renames Ada.Characters.Latin_1;

    function Answer (Part_1, Part_2 : String) return Solution
    is (To_Unbounded_String (Part_1), To_Unbounded_String (Part_2));

    function Answer (Part_1, Part_2 : Int) return Solution
    is (Answer (Img (Part_1), Img (Part_2)));

    function Img (Value : Int) return String
    is (Ada.Strings.Fixed.Trim (Value'Image, Ada.Strings.Left));

    function Read_File (Path : String) return String is
        use Ada.Streams.Stream_IO;

        File : File_Type;
        Raw  : String (1 .. Natural (Ada.Directories.Size (Path)));
        Last : Natural := 0;
    begin
        Open (File, In_File, Path);
        String'Read (Stream (File), Raw);
        Close (File);

        for C of Raw loop
            if C /= Latin_1.CR then
                Last := Last + 1;
                Raw (Last) := C;
            end if;
        end loop;

        while Last > 0 and then Raw (Last) = Latin_1.LF loop
            Last := Last - 1;
        end loop;

        return Raw (1 .. Last);
    end Read_File;

    function Split
       (Text : String; Separator : String) return String_Vectors.Vector
    is
        Result : String_Vectors.Vector;
        Start  : Positive := Text'First;
        Found  : Natural;
    begin
        loop
            Found :=
               (if Start > Text'Last
                then 0
                else Ada.Strings.Fixed.Index (Text, Separator, Start));
            exit when Found = 0;
            Result.Append (Text (Start .. Found - 1));
            Start := Found + Separator'Length;
        end loop;

        Result.Append (Text (Start .. Text'Last));
        return Result;
    end Split;

    function Lines (Text : String) return String_Vectors.Vector
    is (Split (Text, [Latin_1.LF]));

end AoC;
