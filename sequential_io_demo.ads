--  Ada 2022 topic: Ada.Sequential_IO.
pragma Ada_2022;
package Sequential_IO_Demo is
   --  Write three Integers sequentially; read them back; return True
   --  if they match 10, 20, 30.
   function Roundtrip_Three (Path : String) return Boolean;
end Sequential_IO_Demo;
