module trace_logger;

   integer fd;

   initial begin
      fd = $fopen("rtl_trace.log","w");
   end

   always @(posedge pinaka_tb.top_instance.clk) begin

      if (pinaka_tb.top_instance.core.wb_valid) begin

         $fwrite(fd,
           "core 0: pc=%08x instr=%08x\n",
           pinaka_tb.top_instance.core.wb_pc,
           pinaka_tb.top_instance.core.wb_instr
         );

      end
   end

endmodule
