with Day_01;
with Day_02;
with Day_03;
with Day_04;
with Day_05;
with Day_06;
with Day_07;
with Day_08;
with Day_09;
with Day_10;
with Day_11;
with Day_12;

with AoC;

package AoC_Calendar is

   Solvers : constant array (AoC.Day_Number) of AoC.Solver :=
     [1 => Day_01.Solve'Access,
      2 => Day_02.Solve'Access,
      3 => Day_03.Solve'Access,
      4 => Day_04.Solve'Access,
      5 => Day_05.Solve'Access,
      6 => Day_06.Solve'Access,
      7 => Day_07.Solve'Access,
      8 => Day_08.Solve'Access,
      9 => Day_09.Solve'Access,
      10 => Day_10.Solve'Access,
      11 => Day_11.Solve'Access,
      12 => Day_12.Solve'Access];

end AoC_Calendar;
