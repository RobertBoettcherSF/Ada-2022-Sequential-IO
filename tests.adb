pragma Ada_2022;
with Ada.Assertions; use Ada.Assertions;
with Ada.Directories;
with Ada.Text_IO; use Ada.Text_IO;
with Sequential_IO_Demo;
procedure Tests is
   Path : constant String := "/tmp/ada2022_sequential_io.bin";
begin
   Assert (Sequential_IO_Demo.Roundtrip_Three (Path));
   Put_Line ("PASS Sequential_IO Write/Read stream of Integers");
   if Ada.Directories.Exists (Path) then
      Ada.Directories.Delete_File (Path);
   end if;
   Put_Line ("All Sequential_IO topic tests passed.");
end Tests;
