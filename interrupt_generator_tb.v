module interrupt_generator_tb();
reg watchdog_irq;
reg brownout_irq;
reg power_fail_irq;
reg clock_fail_irq;
reg wakeup_irq;
reg system_sleep_irq;

reg watchdog_irq_enable;
reg brownout_irq_enable;
reg power_fail_irq_enable;
reg clock_fail_irq_enable;
reg wakeup_irq_enable;
reg system_sleep_irq_enable;
reg global_interrupt_enable;

 wire watchdog_irq_out;
 wire brownout_irq_out;
 wire power_fail_irq_out;
 wire clock_fail_irq_out;
 wire wakeup_irq_out;
 wire system_sleep_irq_out;
 wire global_interrupt;

 //integer i; -> // randomization

//interrupt_generator DUT (.*); 
//
interrupt_generator DUT (
    watchdog_irq,
    brownout_irq,
    power_fail_irq,
    clock_fail_irq,
    wakeup_irq,
    system_sleep_irq,

    watchdog_irq_enable,
    brownout_irq_enable,
    power_fail_irq_enable,
    clock_fail_irq_enable,
    wakeup_irq_enable,
    system_sleep_irq_enable,
    global_interrupt_enable,

    watchdog_irq_out,
    brownout_irq_out,
    power_fail_irq_out,
    clock_fail_irq_out,
    wakeup_irq_out,
    system_sleep_irq_out,
    global_interrupt
);

task reset (); begin 

 watchdog_irq = 0;
 brownout_irq = 0;
 power_fail_irq = 0;
 clock_fail_irq = 0;
 wakeup_irq = 0;
 system_sleep_irq = 0;

 watchdog_irq_enable = 0;
 brownout_irq_enable = 0;
 power_fail_irq_enable = 0;
 clock_fail_irq_enable = 0;
 wakeup_irq_enable = 0;
 system_sleep_irq_enable = 0;
 global_interrupt_enable = 0;
 end 
endtask

initial begin 
 watchdog_irq = 0;
 brownout_irq = 0;
 power_fail_irq = 0;
 clock_fail_irq = 0;
 wakeup_irq = 0;
 system_sleep_irq = 0;

 watchdog_irq_enable = 0;
 brownout_irq_enable = 0;
 power_fail_irq_enable = 0;
 clock_fail_irq_enable = 0;
 wakeup_irq_enable = 0;
 system_sleep_irq_enable = 0;
 global_interrupt_enable = 0;
#2;
$display ("global_interrupt = %0b",global_interrupt);

 global_interrupt_enable = 1;
 brownout_irq = 1;
 brownout_irq_enable = 1;
#2;
$display ("global_interrupt = %0b",global_interrupt);
reset ();
#1;

 global_interrupt_enable = 1;
clock_fail_irq = 1;
system_sleep_irq = 1;
clock_fail_irq_enable = 1;
system_sleep_irq_enable = 1;
#1;
$display ("global_interrupt = %0b",global_interrupt);
#1;
reset ();
#1;

global_interrupt_enable = 1;
clock_fail_irq = 1;
system_sleep_irq = 1;
clock_fail_irq_enable = 0;
system_sleep_irq_enable = 0;
#1;
$display ("global_interrupt = %0b",global_interrupt);
 



/* RANDOMIZATION 

for (i = 0; i < 20; i = i + 1)
begin
    watchdog_irq = $random;
    brownout_irq = $random;
    power_fail_irq = $random;
    clock_fail_irq = $random;
    wakeup_irq = $random;
    system_sleep_irq = $random;

    watchdog_irq_enable = $random;
    brownout_irq_enable = $random;
    power_fail_irq_enable = $random;
    clock_fail_irq_enable = $random;
    wakeup_irq_enable = $random;
    system_sleep_irq_enable = $random;
    global_interrupt_enable = $random;

    #2;

    // INPUTS AND ENABLES
    $display("Test=%0d | watchdog_irq=%0b, brownout_irq=%0b, power_fail_irq=%0b, clock_fail_irq=%0b, wakeup_irq=%0b, system_sleep_irq=%0b, watchdog_irq_enable=%0b, brownout_irq_enable=%0b, power_fail_irq_enable=%0b, clock_fail_irq_enable=%0b, wakeup_irq_enable=%0b, system_sleep_irq_enable=%0b, global_interrupt_enable=%0b",
    i, watchdog_irq, brownout_irq, power_fail_irq, clock_fail_irq, wakeup_irq, system_sleep_irq, watchdog_irq_enable, brownout_irq_enable, power_fail_irq_enable, clock_fail_irq_enable, wakeup_irq_enable, system_sleep_irq_enable, global_interrupt_enable);

    // OUTPUTS
    $display("watchdog_irq_out=%0b, brownout_irq_out=%0b, power_fail_irq_out=%0b, clock_fail_irq_out=%0b, wakeup_irq_out=%0b, system_sleep_irq_out=%0b, global_interrupt=%0b",
    watchdog_irq_out, brownout_irq_out, power_fail_irq_out, clock_fail_irq_out, wakeup_irq_out, system_sleep_irq_out, global_interrupt);

end


$finish; */
end 
endmodule 
