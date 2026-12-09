module interrupt_generator (
// interrupt inputs 
input wire watchdog_irq,
input wire brownout_irq,
input wire power_fail_irq,
input wire clock_fail_irq,
input wire wakeup_irq,
input wire system_sleep_irq,

// interrupt enables 

input wire watchdog_irq_enable,
input wire brownout_irq_enable,
input wire power_fail_irq_enable,
input wire clock_fail_irq_enable,
input wire wakeup_irq_enable,
input wire  system_sleep_irq_enable,
input wire global_interrupt_enable,

// individual interrupt outputs 
output wire watchdog_irq_out,
output wire brownout_irq_out,
output wire power_fail_irq_out,
output wire clock_fail_irq_out,
output wire wakeup_irq_out,
output wire system_sleep_irq_out,

// Global interrupt output
output wire global_interrupt // entire system output. 
); 

// interrupt gating 
assign watchdog_irq_out = global_interrupt_enable && // all conditions must be TRUE to execute the statement. 
       	watchdog_irq && // when irq given 
	watchdog_irq_enable; // individual switch should be on. 

assign brownout_irq_out = global_interrupt_enable &&
       	brownout_irq && 
       	brownout_irq_enable;

assign power_fail_irq_out = global_interrupt_enable &&
       	power_fail_irq &&
       	power_fail_irq_enable;

assign clock_fail_irq_out = global_interrupt_enable &&
       	clock_fail_irq &&
       	clock_fail_irq_enable;

assign wakeup_irq_out = global_interrupt_enable && 
	wakeup_irq && 
	wakeup_irq_enable;

assign system_sleep_irq_out = global_interrupt_enable && 
	system_sleep_irq && 
	system_sleep_irq_enable;

// Global interrupt gating
assign global_interrupt = global_interrupt_enable &&  
(
watchdog_irq_out | // bitwise or -> we are using scalar output .
brownout_irq_out | 
power_fail_irq_out | // any module produce o/p so then assign value to the global interrupt. 
clock_fail_irq_out |
wakeup_irq_out |
system_sleep_irq_out 
);

    endmodule 
