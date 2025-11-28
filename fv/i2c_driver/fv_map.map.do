
//input ports
add mapped point clock clock -type PI PI
add mapped point reset reset -type PI PI
add mapped point data_p[7] data_p[7] -type PI PI
add mapped point data_p[6] data_p[6] -type PI PI
add mapped point data_p[5] data_p[5] -type PI PI
add mapped point data_p[4] data_p[4] -type PI PI
add mapped point data_p[3] data_p[3] -type PI PI
add mapped point data_p[2] data_p[2] -type PI PI
add mapped point data_p[1] data_p[1] -type PI PI
add mapped point data_p[0] data_p[0] -type PI PI
add mapped point enable enable -type PI PI

//output ports
add mapped point busy busy -type PO PO
add mapped point scl scl -type PO PO

//inout ports
add mapped point sda sda




//Sequential Pins
add mapped point sda_drive_low/q sda_drive_low_reg/Q  -type DFF DFF
add mapped point counter[9]/q counter_reg[9]/Q  -type DFF DFF
add mapped point bit_index[2]/q bit_index_reg[2]/Q  -type DFF DFF
add mapped point counter[8]/q counter_reg[8]/Q  -type DFF DFF
add mapped point counter[7]/q counter_reg[7]/Q  -type DFF DFF
add mapped point counter[5]/q counter_reg[5]/Q  -type DFF DFF
add mapped point bit_index[1]/q bit_index_reg[1]/Q  -type DFF DFF
add mapped point counter[6]/q counter_reg[6]/Q  -type DFF DFF
add mapped point bit_index[0]/q bit_index_reg[0]/Q  -type DFF DFF
add mapped point counter[3]/q counter_reg[3]/Q  -type DFF DFF
add mapped point scl_int/q scl_int_reg/Q  -type DFF DFF
add mapped point state[0]/q state_reg[0]/Q  -type DFF DFF
add mapped point counter[4]/q counter_reg[4]/Q  -type DFF DFF
add mapped point counter[2]/q counter_reg[2]/Q  -type DFF DFF
add mapped point data_reg[7]/q data_reg_reg[7]/Q  -type DFF DFF
add mapped point data_reg[0]/q data_reg_reg[0]/Q  -type DFF DFF
add mapped point data_reg[1]/q data_reg_reg[1]/Q  -type DFF DFF
add mapped point data_reg[2]/q data_reg_reg[2]/Q  -type DFF DFF
add mapped point data_reg[4]/q data_reg_reg[4]/Q  -type DFF DFF
add mapped point data_reg[6]/q data_reg_reg[6]/Q  -type DFF DFF
add mapped point data_reg[5]/q data_reg_reg[5]/Q  -type DFF DFF
add mapped point data_reg[3]/q data_reg_reg[3]/Q  -type DFF DFF
add mapped point state[2]/q state_reg[2]/Q  -type DFF DFF
add mapped point state[1]/q state_reg[1]/Q  -type DFF DFF
add mapped point counter[1]/q counter_reg[1]/Q  -type DFF DFF
add mapped point scl_prev/q scl_prev_reg/Q  -type DFF DFF
add mapped point counter[0]/q counter_reg[0]/QN  -type DFF DFF



//Black Boxes



//Empty Modules as Blackboxes
