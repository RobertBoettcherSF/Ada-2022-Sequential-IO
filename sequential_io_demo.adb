pragma Ada_2022;
with Ada.Sequential_IO;
package body Sequential_IO_Demo is
   package Int_IO is new Ada.Sequential_IO (Integer);
   function Roundtrip_Three (Path : String) return Boolean is
      F : Int_IO.File_Type;
      A, B, C : Integer;
   begin
      Int_IO.Create (F, Int_IO.Out_File, Path);
      Int_IO.Write (F, 10);
      Int_IO.Write (F, 20);
      Int_IO.Write (F, 30);
      Int_IO.Close (F);
      Int_IO.Open (F, Int_IO.In_File, Path);
      Int_IO.Read (F, A);
      Int_IO.Read (F, B);
      Int_IO.Read (F, C);
      Int_IO.Close (F);
      return A = 10 and then B = 20 and then C = 30;
   end Roundtrip_Three;
end Sequential_IO_Demo;
