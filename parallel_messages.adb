with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure parallel_messages is
   task type Message_Task;
   
   task body Message_Task is
      package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
      Gen : Random_Int.Generator;
      Delay_Time : Integer;
   begin
      Random_Int.Reset(Gen);
      Delay_Time := Random_Int.Random(Gen) mod 5 + 1; -- Random delay between 1-5 seconds
      
      delay Duration(Delay_Time);
      Ada.Text_IO.Put_Line("Task " & Message_Task'Identity_Image & " printing message after " & 
                           Integer'Image(Delay_Time) & " seconds");
   end Message_Task;
   
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   
begin
   Ada.Text_IO.Put_Line("Main program started");
   -- Tasks will execute in parallel and print messages
   delay 8.0; -- Wait for all tasks to complete
   Ada.Text_IO.Put_Line("Main program ending");
end parallel_messages;