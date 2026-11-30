with Ada.Command_Line;
with Ada.Directories;
with Ada.Real_Time;
with Ada.Strings.Unbounded;
with Ada.Text_IO;

with AoC;
with AoC_Calendar;

procedure Main is

   use Ada.Text_IO;

   Base_Path : constant String := "../inputs/day";

   --  Returns False if the input file is missing
   function Run (Day : AoC.Day_Number) return Boolean is
      use Ada.Real_Time;
      use Ada.Strings.Unbounded;

      Path : constant String :=
        Base_Path & AoC.Img (AoC.Int (Day)) & ".txt";
   begin
      if not Ada.Directories.Exists (Path) then
         Put_Line (Standard_Error, "Input file not found: " & Path);
         return False;
      end if;

      declare
         Input   : constant String := AoC.Read_File (Path);
         Start   : constant Time := Clock;
         Result  : constant AoC.Solution := AoC_Calendar.Solvers (Day) (Input);
         Elapsed : constant Duration := To_Duration (Clock - Start);
      begin
         New_Line;
         Put_Line ("=== Day" & Day'Image & " ===");
         Put_Line ("  Part 1: " & To_String (Result.Part_1));
         Put_Line ("  Part 2: " & To_String (Result.Part_2));
         Put_Line ("  Time  :" & Duration'Image (Elapsed * 1_000) & " ms");
      end;

      return True;
   end Run;

   --  Returns 0 if Text is not a valid day
   function Parse_Day (Text : String) return Natural is
      Value : Integer := 0;
   begin
      begin
         Value := Integer'Value (Text);
      exception
         when Constraint_Error => null;
      end;

      if Value in AoC.Day_Number then
         return Value;
      end if;

      Put_Line (Standard_Error, "Not a day between 1 and 12: " & Text);
      return 0;
   end Parse_Day;

   Day : Natural;

begin
   if Ada.Command_Line.Argument_Count > 0 then
      Day := Parse_Day (Ada.Command_Line.Argument (1));
      if Day = 0 or else not Run (Day) then
         Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      end if;
      return;
   end if;

   loop
      New_Line;
      Put ("Choose a day (1-12, or q to exit): ");
      exit when End_Of_File;

      declare
         Choice : constant String := Get_Line;
      begin
         exit when Choice = "q";
         Day := Parse_Day (Choice);
         if Day /= 0 and then not Run (Day) then
            null;
         end if;
      end;
   end loop;
end Main;
