module testbench;
    logic clk, rst;

    riscv_single_cycle dut (
        .clk(clk), .rst(rst)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    always @(posedge clk) begin
        if (!rst)
            $display("t=%0t  PC=%0d  instr=%h  alu_result=%0d  reg_write=%b  mem_write=%b  branch=%b  zero=%b",
                     $time, dut.pc, dut.instr, $signed(dut.alu_result),
                     dut.reg_write, dut.mem_write, dut.branch, dut.zero);
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);

        rst = 1'b1;
        #12 rst = 1'b0;

        repeat (8) @(posedge clk);
        #1;

        $display("----------------------------------------");
        $display("x1 = %0d  (beklenen 10)", dut.u_rf.regs[1]);
        $display("x2 = %0d  (beklenen 6)",  dut.u_rf.regs[2]);
        $display("x3 = %0d  (beklenen 16)", dut.u_rf.regs[3]);
        $display("x4 = %0d  (beklenen 4)",  dut.u_rf.regs[4]);
        $display("x5 = %0d  (beklenen 16)", dut.u_rf.regs[5]);
        $display("x6 = %0d  (beklenen 0)",  dut.u_rf.regs[6]);
        $display("x7 = %0d  (beklenen 20)", dut.u_rf.regs[7]);
        $display("RAM[4] = %0d  (beklenen 16)", dut.u_dmem.ram[1]);
        $display("PC = %0d  (beklenen 36)", dut.pc);

        if (dut.u_rf.regs[1] == 10 && dut.u_rf.regs[2] == 6  &&
            dut.u_rf.regs[3] == 16 && dut.u_rf.regs[4] == 4  &&
            dut.u_rf.regs[5] == 16 && dut.u_rf.regs[6] == 0  &&
            dut.u_rf.regs[7] == 20 && dut.u_dmem.ram[1] == 16)
            $display("SONUC: TEST BASARILI");
        else
            $display("SONUC: TEST BASARISIZ");

        $finish;
    end
endmodule
