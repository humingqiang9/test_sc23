with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification; 
with Ada.Numerics.Float_Random;

procedure Parallel_Tasks is
   package Random renames Ada.Numerics.Float_Random;
   
   -- 定义任务类型
   task type Worker_Task is
      entry Start(ID: Integer);
   end Worker_Task;
   
   -- 实现任务类型
   task body Worker_Task is
      My_ID: Integer;
      Seed: Random.Generator;
   begin
      accept Start(ID: Integer) do
         My_ID := ID;
      end Start;
      
      -- 生成随机延迟以演示并行性
      Random.Reset(Seed);
      delay Duration(Random.Random(Seed) * 2.0); -- 最多2秒的随机延迟
      
      Put_Line("Task " & Integer'Image(My_ID) & " is executing");
      
      -- 打印多条消息
      for I in 1..3 loop
         Put_Line("Task " & Integer'Image(My_ID) & " - Message" & Integer'Image(I));
         delay 0.5; -- 短暂延迟
      end loop;
      
      Put_Line("Task " & Integer'Image(My_ID) & " completed");
   exception
      when others =>
         Put_Line("Task " & Integer'Image(My_ID) & " encountered an error");
   end Worker_Task;
   
   -- 声明任务实例
   Task1: Worker_Task;
   Task2: Worker_Task;
   Task3: Worker_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   
   Put_Line("All tasks started, waiting for completion...");
   
   -- 主程序等待一段时间以确保任务完成
   delay 5.0;
   
   Put_Line("Main procedure completed");
end Parallel_Tasks;