with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Tasks is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   Gen : Random_Int.Generator;
   subtype Message_Range is Integer range 1..100;
   package Random_Msg is new Ada.Numerics.Discrete_Random(Message_Range);
   Msg_Gen : Random_Msg.Generator;

   -- 定义任务类型
   task type Worker_Task is
      entry Start(ID : in Integer);
   end Worker_Task;

   -- 任务实现
   task body Worker_Task is
      My_ID : Integer;
      Local_Msg_Gen : Random_Msg.Generator := Msg_Gen; -- 为每个任务创建本地随机数生成器
      Rand_Delay : Message_Range;
      Rand_Num : Message_Range;
   begin
      accept Start(ID : in Integer) do
         My_ID := ID;
      end Start;

      for I in 1..3 loop
         Rand_Delay := Random_Msg.Random(Local_Msg_Gen);
         Rand_Num := Random_Msg.Random(Local_Msg_Gen);
         delay Duration(Rand_Delay * 0.01); -- 随机延迟
         Put_Line("Task " & Integer'Image(My_ID) & " - Message" & Integer'Image(I) & 
                  " (Random delay: " & Message_Range'Image(Rand_Delay) & 
                  ", Random num: " & Message_Range'Image(Rand_Num) & ")");
      end loop;
   end Worker_Task;

   -- 声明任务实例
   Task_1 : Worker_Task;
   Task_2 : Worker_Task;
   Task_3 : Worker_Task;

begin
   Random_Msg.Reset(Msg_Gen); -- 初始化随机数生成器
   -- 启动任务
   Task_1.Start(1);
   Task_2.Start(2);
   Task_3.Start(3);

   Put_Line("All tasks started, waiting for completion...");
   
   -- 等待所有任务完成
   delay 2.0;
end Parallel_Tasks;