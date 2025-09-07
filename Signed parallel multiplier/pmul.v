`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Hanish
// 
// Create Date: 28.08.2025 14:18:34
// Design Name: 
// Module Name: pmul
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module pe(input a , input b, input c, input sb, output carry, output sum);
wire x;

assign x= a&b;
assign sum = x^sb^c;
assign carry= (x&c)|(sb&c)| (sb&x);
endmodule 

module pe2(input a , input b, input c, input sb, input extra , output carry, output sum);
wire x,ysum,ycarry;

assign x= a&b;
assign sum = x^sb^c^extra;
assign carry= (x&c)|(sb&c)| (sb&x)| (sb&extra)| (extra&x)|(extra&c);
endmodule

module ha(input a, input b, output sha, output cha );
assign sha= a^b;
assign cha=a&b;
endmodule
module fa(input a, input b,input cin, output sfa, output cfa);
assign sfa=a^b^cin;
assign cfa=(a&b)|(b&cin)|(cin&a);
endmodule

module pmul(input [3:0]a, input [3:0]b, output [6:0]pr );
wire [15:0]cout,so;
wire [2:0]hcarry,hsum;
wire fsum,fcarry;
pe r0 (a[0], b[0], 1'b0, 1'b0,cout[0],pr[0]); 
pe r1 (a[1], b[0], cout[0], 1'b0,cout[1],so[0]);
pe r2 (a[2], b[0], cout[1], 1'b0,cout[2],so[1]);
pe r3 (a[3], b[0], cout[2], 1'b0,cout[3],so[2]);
pe r4 (a[0], b[1], 1'b0, so[0],cout[4],so[3]);
assign pr[1]=so[3];
pe r5 (a[1], b[1], cout[4],so[1],cout[5],so[4]);
pe r6 (a[2], b[1], cout[5],so[2],cout[6],so[5]);
pe2 r7 (a[3], b[1], cout[6],cout[3],a[3]&b[0],cout[7],so[6]);
pe r8 (a[0], b[2], 1'b0,so[4],cout[8],so[7]);
assign pr[2]= so[7];
pe r9 (a[1], b[2], cout[8],so[5],cout[9],so[8]);
pe r10 (a[2], b[2], cout[9],so[6],cout[10],so[9]);

ha ha1(so[2],a[3]&b[1],hsum[0],hcarry[0]);

pe2 r11 (a[3], b[2], cout[10],cout[7],hsum[0],cout[11],so[10]);
pe r12( ~a[0],b[3],b[3],so[8],cout[12],so[11]);



pe r13( ~a[1],b[3],cout[12],so[9],cout[13],so[12]);
pe r14( ~a[2],b[3],cout[13],so[10],cout[14],so[13]);

fa fa1(a[3]&b[0],a[3]&b[1],a[3]&b[2],fsum,fcarry);
ha ha2(fsum,hcarry[0],hsum[1],hcarry[1]);

pe2 r15( ~a[3],b[3],cout[14],hsum[1],cout[11],cout[15],so[14]);


assign pr[6:3]={so[14],so[13],so[12],so[11]};

endmodule
