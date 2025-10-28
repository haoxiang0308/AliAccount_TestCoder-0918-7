with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Task_Example is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   Gen : Random_Int.Generator;

   task type Printer_Task(Id : Integer);
   task body Printer_Task is
   begin
      for I in 1..5 loop
         declare
            Delay_Time : constant Float := 0.1 + Float(Random_Int.Random(Gen)) * 0.5;
         begin
            delay Duration(Delay_Time);
            Ada.Text_IO.Put_Line("Task " & Integer'Image(Id) & " - Message " & Integer'Image(I));
         end;
      end loop;
   end Printer_Task;

   Task_1 : Printer_Task(Id => 1);
   Task_2 : Printer_Task(Id => 2);
   Task_3 : Printer_Task(Id => 3);

begin
   Random_Int.Reset(Gen);
   Ada.Text_IO.Put_Line("Starting parallel tasks...");
   delay 3.0;
   Ada.Text_IO.Put_Line("All tasks completed.");
end Task_Example;