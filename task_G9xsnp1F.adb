with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Float_Random;

procedure Task_G9xsnp1F is
   task type Printer_Task;
   type Task_Access is access Printer_Task;
   
   task body Printer_Task is
      Id : Integer := 0;
      Rnd : Ada.Numerics.Float_Random.Generator;
   begin
      -- Initialize random number generator
      Ada.Numerics.Float_Random.Reset(Rnd);
      
      -- Generate a random ID for this task
      Id := Integer(Ada.Numerics.Float_Random.Random(Rnd) * 1000.0);
      
      for I in 1..5 loop
         Put_Line("Task " & Integer'Image(Id) & " printing message " & Integer'Image(I));
         delay 0.1; -- Small delay to allow other tasks to execute
      end loop;
   end Printer_Task;
   
   -- Create multiple tasks
   T1 : Printer_Task;
   T2 : Printer_Task;
   T3 : Printer_Task;
   
begin
   Put_Line("Main program starting...");
   
   -- The tasks will execute in parallel
   delay 1.0; -- Wait for tasks to complete
   
   Put_Line("Main program ending...");
end Task_G9xsnp1F;