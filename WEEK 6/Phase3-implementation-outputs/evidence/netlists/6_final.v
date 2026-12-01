module clock_div (in,
    out,
    resetb,
    N);
 input in;
 output out;
 input resetb;
 input [2:0] N;

 wire net1;
 wire net2;
 wire net3;
 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire in_regs;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _088_;
 wire _090_;
 wire _091_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire \even_0.N[0] ;
 wire \even_0.N[1] ;
 wire \even_0.N[2] ;
 wire \even_0.counter[0] ;
 wire \even_0.counter[1] ;
 wire \even_0.counter[2] ;
 wire \even_0.out_counter ;
 wire \odd_0.counter2[0] ;
 wire \odd_0.counter2[1] ;
 wire \odd_0.counter2[2] ;
 wire \odd_0.counter[0] ;
 wire \odd_0.counter[1] ;
 wire \odd_0.counter[2] ;
 wire \odd_0.initial_begin[0] ;
 wire \odd_0.initial_begin[1] ;
 wire \odd_0.initial_begin[2] ;
 wire \odd_0.interm_3[0] ;
 wire \odd_0.old_N[0] ;
 wire \odd_0.old_N[1] ;
 wire \odd_0.old_N[2] ;
 wire \odd_0.out_counter ;
 wire \odd_0.out_counter2 ;
 wire \odd_0.rst_pulse ;
 wire net5;
 wire net4;
 wire \syncNp[0] ;
 wire \syncNp[1] ;
 wire \syncNp[2] ;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire clknet_0_in;
 wire clknet_1_0__leaf_in;
 wire clknet_0_in_regs;
 wire clknet_1_0__leaf_in_regs;
 wire clknet_1_1__leaf_in_regs;
 wire delaynet_0_in;
 wire delaynet_1_in;

 sky130_fd_sc_hd__inv_1 _116_ (.A(\odd_0.initial_begin[0] ),
    .Y(_000_));
 sky130_fd_sc_hd__inv_1 _117_ (.A(\even_0.counter[0] ),
    .Y(_013_));
 sky130_fd_sc_hd__o22ai_1 _118_ (.A1(_086_),
    .A2(_088_),
    .B1(_091_),
    .B2(\even_0.N[0] ),
    .Y(net5));
 sky130_fd_sc_hd__inv_1 _119_ (.A(\odd_0.counter2[1] ),
    .Y(_019_));
 sky130_fd_sc_hd__o21a_4 _121_ (.A1(\even_0.N[2] ),
    .A2(\even_0.N[1] ),
    .B1(\even_0.N[0] ),
    .X(_094_));
 sky130_fd_sc_hd__nor2b_1 _122_ (.A(\odd_0.counter[2] ),
    .B_N(_009_),
    .Y(_095_));
 sky130_fd_sc_hd__and2_1 _123_ (.A(_094_),
    .B(_095_),
    .X(_096_));
 sky130_fd_sc_hd__xnor2_1 _124_ (.A(\odd_0.out_counter ),
    .B(_096_),
    .Y(_097_));
 sky130_fd_sc_hd__nand2b_1 _125_ (.A_N(\odd_0.rst_pulse ),
    .B(_097_),
    .Y(_039_));
 sky130_fd_sc_hd__nand3b_1 _126_ (.A_N(\even_0.N[2] ),
    .B(\even_0.N[1] ),
    .C(\odd_0.old_N[1] ),
    .Y(_098_));
 sky130_fd_sc_hd__xnor2_1 _127_ (.A(\even_0.N[1] ),
    .B(\odd_0.old_N[1] ),
    .Y(_099_));
 sky130_fd_sc_hd__inv_1 _128_ (.A(\even_0.N[0] ),
    .Y(\odd_0.interm_3[0] ));
 sky130_fd_sc_hd__nand3_1 _129_ (.A(\even_0.N[2] ),
    .B(\odd_0.old_N[2] ),
    .C(_099_),
    .Y(_100_));
 sky130_fd_sc_hd__o21ai_0 _130_ (.A1(\odd_0.old_N[2] ),
    .A2(_098_),
    .B1(_100_),
    .Y(_101_));
 sky130_fd_sc_hd__nor2_1 _132_ (.A(\odd_0.rst_pulse ),
    .B(_094_),
    .Y(_103_));
 sky130_fd_sc_hd__a31oi_1 _133_ (.A1(\even_0.N[0] ),
    .A2(\odd_0.old_N[0] ),
    .A3(_101_),
    .B1(_103_),
    .Y(_038_));
 sky130_fd_sc_hd__nor2b_1 _134_ (.A(\odd_0.counter2[2] ),
    .B_N(_022_),
    .Y(_104_));
 sky130_fd_sc_hd__nor2_1 _135_ (.A(\odd_0.rst_pulse ),
    .B(_104_),
    .Y(_105_));
 sky130_fd_sc_hd__nor2_1 _136_ (.A(\even_0.N[2] ),
    .B(_105_),
    .Y(_106_));
 sky130_fd_sc_hd__o21ba_2 _137_ (.A1(\odd_0.initial_begin[0] ),
    .A2(\odd_0.initial_begin[1] ),
    .B1_N(_004_),
    .X(_107_));
 sky130_fd_sc_hd__nor3_4 _138_ (.A(\odd_0.initial_begin[2] ),
    .B(_088_),
    .C(_107_),
    .Y(_108_));
 sky130_fd_sc_hd__xnor2_1 _139_ (.A(\odd_0.out_counter ),
    .B(\odd_0.out_counter2 ),
    .Y(_086_));
 sky130_fd_sc_hd__or2_2 _140_ (.A(_022_),
    .B(_020_),
    .X(_109_));
 sky130_fd_sc_hd__a211oi_1 _141_ (.A1(_108_),
    .A2(_109_),
    .B1(\odd_0.rst_pulse ),
    .C1(\odd_0.counter2[2] ),
    .Y(_110_));
 sky130_fd_sc_hd__and4b_1 _142_ (.A_N(\odd_0.rst_pulse ),
    .B(\odd_0.counter2[2] ),
    .C(_020_),
    .D(_108_),
    .X(_111_));
 sky130_fd_sc_hd__nor3_2 _143_ (.A(_106_),
    .B(_110_),
    .C(_111_),
    .Y(_037_));
 sky130_fd_sc_hd__nor2_1 _144_ (.A(\odd_0.rst_pulse ),
    .B(_095_),
    .Y(_040_));
 sky130_fd_sc_hd__nor2_1 _145_ (.A(\even_0.N[2] ),
    .B(_040_),
    .Y(_041_));
 sky130_fd_sc_hd__nor2_1 _146_ (.A(_009_),
    .B(_007_),
    .Y(_042_));
 sky130_fd_sc_hd__o21bai_1 _147_ (.A1(_088_),
    .A2(_042_),
    .B1_N(\odd_0.counter[2] ),
    .Y(_043_));
 sky130_fd_sc_hd__nand3_1 _148_ (.A(\odd_0.counter[2] ),
    .B(_007_),
    .C(_094_),
    .Y(_044_));
 sky130_fd_sc_hd__a21oi_1 _149_ (.A1(_043_),
    .A2(_044_),
    .B1(\odd_0.rst_pulse ),
    .Y(_045_));
 sky130_fd_sc_hd__nor2_1 _151_ (.A(_041_),
    .B(_045_),
    .Y(_035_));
 sky130_fd_sc_hd__nor2b_1 _152_ (.A(\odd_0.initial_begin[2] ),
    .B_N(_107_),
    .Y(_046_));
 sky130_fd_sc_hd__nand2_1 _153_ (.A(_002_),
    .B(_094_),
    .Y(_047_));
 sky130_fd_sc_hd__mux2i_1 _154_ (.A0(_046_),
    .A1(\odd_0.initial_begin[2] ),
    .S(_047_),
    .Y(_048_));
 sky130_fd_sc_hd__o211ai_1 _155_ (.A1(\even_0.N[1] ),
    .A2(\even_0.N[0] ),
    .B1(\odd_0.rst_pulse ),
    .C1(\even_0.N[2] ),
    .Y(_049_));
 sky130_fd_sc_hd__o21ai_0 _156_ (.A1(\odd_0.rst_pulse ),
    .A2(_048_),
    .B1(_049_),
    .Y(_034_));
 sky130_fd_sc_hd__nor4_1 _157_ (.A(_013_),
    .B(\even_0.N[0] ),
    .C(\even_0.counter[2] ),
    .D(\even_0.counter[1] ),
    .Y(_050_));
 sky130_fd_sc_hd__xor2_1 _158_ (.A(\even_0.out_counter ),
    .B(_050_),
    .X(_033_));
 sky130_fd_sc_hd__nor2_1 _159_ (.A(\even_0.counter[2] ),
    .B(_017_),
    .Y(_051_));
 sky130_fd_sc_hd__a21boi_0 _160_ (.A1(\odd_0.interm_3[0] ),
    .A2(_015_),
    .B1_N(\even_0.counter[2] ),
    .Y(_052_));
 sky130_fd_sc_hd__o21ai_4 _161_ (.A1(\even_0.N[2] ),
    .A2(\even_0.N[1] ),
    .B1(\even_0.N[0] ),
    .Y(_088_));
 sky130_fd_sc_hd__a31o_2 _162_ (.A1(\odd_0.interm_3[0] ),
    .A2(_015_),
    .A3(_051_),
    .B1(_052_),
    .X(_032_));
 sky130_fd_sc_hd__nand2b_1 _163_ (.A_N(\even_0.counter[2] ),
    .B(_017_),
    .Y(_053_));
 sky130_fd_sc_hd__nor2_1 _164_ (.A(\even_0.N[1] ),
    .B(_053_),
    .Y(_054_));
 sky130_fd_sc_hd__inv_1 _165_ (.A(\even_0.N[1] ),
    .Y(_010_));
 sky130_fd_sc_hd__nor2_1 _166_ (.A(_010_),
    .B(_053_),
    .Y(_055_));
 sky130_fd_sc_hd__o21ai_0 _167_ (.A1(\even_0.N[0] ),
    .A2(_055_),
    .B1(\even_0.counter[0] ),
    .Y(_056_));
 sky130_fd_sc_hd__o31ai_1 _168_ (.A1(\even_0.counter[0] ),
    .A2(\even_0.N[0] ),
    .A3(_054_),
    .B1(_056_),
    .Y(_031_));
 sky130_fd_sc_hd__nand2_1 _169_ (.A(_016_),
    .B(_053_),
    .Y(_057_));
 sky130_fd_sc_hd__o21ai_0 _170_ (.A1(\even_0.N[2] ),
    .A2(_053_),
    .B1(_057_),
    .Y(_058_));
 sky130_fd_sc_hd__nand2_1 _171_ (.A(\even_0.N[0] ),
    .B(\even_0.counter[1] ),
    .Y(_059_));
 sky130_fd_sc_hd__o21ai_0 _173_ (.A1(\even_0.N[0] ),
    .A2(_058_),
    .B1(_059_),
    .Y(_030_));
 sky130_fd_sc_hd__o21ai_0 _174_ (.A1(\odd_0.initial_begin[2] ),
    .A2(_107_),
    .B1(_094_),
    .Y(_060_));
 sky130_fd_sc_hd__xnor2_1 _175_ (.A(_000_),
    .B(_060_),
    .Y(_061_));
 sky130_fd_sc_hd__mux2i_1 _176_ (.A0(_061_),
    .A1(_012_),
    .S(\odd_0.rst_pulse ),
    .Y(_029_));
 sky130_fd_sc_hd__inv_1 _177_ (.A(\odd_0.counter[0] ),
    .Y(_005_));
 sky130_fd_sc_hd__nor2_1 _178_ (.A(_088_),
    .B(_095_),
    .Y(_062_));
 sky130_fd_sc_hd__nor2_1 _179_ (.A(\odd_0.counter[0] ),
    .B(_090_),
    .Y(_063_));
 sky130_fd_sc_hd__o21ai_0 _180_ (.A1(\odd_0.rst_pulse ),
    .A2(_063_),
    .B1(\even_0.N[0] ),
    .Y(_064_));
 sky130_fd_sc_hd__o31ai_1 _181_ (.A1(\odd_0.rst_pulse ),
    .A2(_005_),
    .A3(_062_),
    .B1(_064_),
    .Y(_027_));
 sky130_fd_sc_hd__inv_1 _182_ (.A(\odd_0.counter[1] ),
    .Y(_006_));
 sky130_fd_sc_hd__nor2_1 _183_ (.A(\even_0.N[2] ),
    .B(\even_0.N[1] ),
    .Y(_090_));
 sky130_fd_sc_hd__o21ai_0 _184_ (.A1(\odd_0.rst_pulse ),
    .A2(_096_),
    .B1(\even_0.N[1] ),
    .Y(_065_));
 sky130_fd_sc_hd__nor2_1 _185_ (.A(\odd_0.rst_pulse ),
    .B(_008_),
    .Y(_066_));
 sky130_fd_sc_hd__nand2_1 _186_ (.A(_062_),
    .B(_066_),
    .Y(_067_));
 sky130_fd_sc_hd__o311ai_0 _187_ (.A1(\odd_0.rst_pulse ),
    .A2(_006_),
    .A3(_094_),
    .B1(_065_),
    .C1(_067_),
    .Y(_026_));
 sky130_fd_sc_hd__inv_1 _188_ (.A(\odd_0.counter2[0] ),
    .Y(_018_));
 sky130_fd_sc_hd__nor3_1 _189_ (.A(\odd_0.rst_pulse ),
    .B(_018_),
    .C(_104_),
    .Y(_068_));
 sky130_fd_sc_hd__a21oi_1 _190_ (.A1(_018_),
    .A2(_104_),
    .B1(\odd_0.rst_pulse ),
    .Y(_069_));
 sky130_fd_sc_hd__o32ai_1 _191_ (.A1(\odd_0.rst_pulse ),
    .A2(\odd_0.counter2[0] ),
    .A3(_108_),
    .B1(_069_),
    .B2(\even_0.N[0] ),
    .Y(_070_));
 sky130_fd_sc_hd__a21oi_1 _192_ (.A1(_108_),
    .A2(_068_),
    .B1(_070_),
    .Y(_025_));
 sky130_fd_sc_hd__inv_1 _193__7 (.A(clknet_1_0__leaf_in_regs),
    .Y(net7));
 sky130_fd_sc_hd__inv_1 _193__8 (.A(clknet_1_0__leaf_in_regs),
    .Y(net8));
 sky130_fd_sc_hd__inv_1 _193__9 (.A(clknet_1_0__leaf_in_regs),
    .Y(net9));
 sky130_fd_sc_hd__mux2i_1 _194_ (.A0(\even_0.out_counter ),
    .A1(clknet_1_0__leaf_in),
    .S(_090_),
    .Y(_091_));
 sky130_fd_sc_hd__inv_1 _195_ (.A(\even_0.counter[1] ),
    .Y(_014_));
 sky130_fd_sc_hd__inv_1 _196_ (.A(\odd_0.initial_begin[1] ),
    .Y(_001_));
 sky130_fd_sc_hd__or3_1 _197_ (.A(\odd_0.rst_pulse ),
    .B(_019_),
    .C(_108_),
    .X(_071_));
 sky130_fd_sc_hd__nor3_1 _198_ (.A(\odd_0.rst_pulse ),
    .B(_021_),
    .C(_104_),
    .Y(_072_));
 sky130_fd_sc_hd__nand2_1 _199_ (.A(_108_),
    .B(_072_),
    .Y(_073_));
 sky130_fd_sc_hd__nand3_1 _200_ (.A(\even_0.N[1] ),
    .B(_104_),
    .C(_108_),
    .Y(_074_));
 sky130_fd_sc_hd__nand2_1 _201_ (.A(\odd_0.rst_pulse ),
    .B(\even_0.N[1] ),
    .Y(_075_));
 sky130_fd_sc_hd__nand4_1 _202_ (.A(_071_),
    .B(_073_),
    .C(_074_),
    .D(_075_),
    .Y(_024_));
 sky130_fd_sc_hd__inv_1 _203_ (.A(_004_),
    .Y(_076_));
 sky130_fd_sc_hd__a21o_1 _204_ (.A1(_076_),
    .A2(\odd_0.initial_begin[0] ),
    .B1(\odd_0.initial_begin[2] ),
    .X(_077_));
 sky130_fd_sc_hd__a21oi_1 _206_ (.A1(_094_),
    .A2(_077_),
    .B1(\odd_0.initial_begin[1] ),
    .Y(_078_));
 sky130_fd_sc_hd__o21ai_0 _207_ (.A1(\odd_0.initial_begin[2] ),
    .A2(_076_),
    .B1(_003_),
    .Y(_079_));
 sky130_fd_sc_hd__a21oi_1 _208_ (.A1(_001_),
    .A2(_003_),
    .B1(\odd_0.rst_pulse ),
    .Y(_080_));
 sky130_fd_sc_hd__o21ai_0 _209_ (.A1(_088_),
    .A2(_079_),
    .B1(_080_),
    .Y(_081_));
 sky130_fd_sc_hd__xnor2_1 _210_ (.A(\even_0.N[2] ),
    .B(_011_),
    .Y(_082_));
 sky130_fd_sc_hd__nand2_1 _211_ (.A(\odd_0.rst_pulse ),
    .B(_082_),
    .Y(_083_));
 sky130_fd_sc_hd__o21ai_0 _212_ (.A1(_078_),
    .A2(_081_),
    .B1(_083_),
    .Y(_028_));
 sky130_fd_sc_hd__and3_1 _213_ (.A(\odd_0.out_counter2 ),
    .B(_104_),
    .C(_108_),
    .X(_084_));
 sky130_fd_sc_hd__a21oi_1 _214_ (.A1(_104_),
    .A2(_108_),
    .B1(\odd_0.out_counter2 ),
    .Y(_085_));
 sky130_fd_sc_hd__o21bai_1 _215_ (.A1(_084_),
    .A2(_085_),
    .B1_N(\odd_0.rst_pulse ),
    .Y(_036_));
 sky130_fd_sc_hd__ha_1 _216_ (.A(_000_),
    .B(_001_),
    .COUT(_002_),
    .SUM(_003_));
 sky130_fd_sc_hd__ha_1 _217_ (.A(\odd_0.initial_begin[0] ),
    .B(_001_),
    .COUT(_004_),
    .SUM(_112_));
 sky130_fd_sc_hd__ha_1 _218_ (.A(_005_),
    .B(_006_),
    .COUT(_007_),
    .SUM(_008_));
 sky130_fd_sc_hd__ha_1 _219_ (.A(\odd_0.counter[0] ),
    .B(_006_),
    .COUT(_009_),
    .SUM(_113_));
 sky130_fd_sc_hd__ha_1 _220_ (.A(\odd_0.interm_3[0] ),
    .B(_010_),
    .COUT(_011_),
    .SUM(_012_));
 sky130_fd_sc_hd__ha_1 _221_ (.A(_013_),
    .B(_014_),
    .COUT(_015_),
    .SUM(_016_));
 sky130_fd_sc_hd__ha_1 _222_ (.A(\even_0.counter[0] ),
    .B(_014_),
    .COUT(_017_),
    .SUM(_114_));
 sky130_fd_sc_hd__ha_1 _223_ (.A(_018_),
    .B(_019_),
    .COUT(_020_),
    .SUM(_021_));
 sky130_fd_sc_hd__ha_1 _224_ (.A(\odd_0.counter2[0] ),
    .B(_019_),
    .COUT(_022_),
    .SUM(_115_));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_0_in (.A(delaynet_1_in),
    .X(clknet_0_in));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_0_in_regs (.A(in_regs),
    .X(clknet_0_in_regs));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_1_0__f_in (.A(clknet_0_in),
    .X(clknet_1_0__leaf_in));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_1_0__f_in_regs (.A(clknet_0_in_regs),
    .X(clknet_1_0__leaf_in_regs));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_1_1__f_in_regs (.A(clknet_0_in_regs),
    .X(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_regs_0_in (.A(in),
    .X(in_regs));
 sky130_fd_sc_hd__clkbuf_8 clkload0 (.A(clknet_1_0__leaf_in_regs));
 sky130_fd_sc_hd__clkbuf_2 delaybuf_0_in (.A(in),
    .X(delaynet_0_in));
 sky130_fd_sc_hd__clkdlybuf4s25_2 delaybuf_1_in (.A(delaynet_0_in),
    .X(delaynet_1_in));
 sky130_fd_sc_hd__dfstp_1 \even_0.counter[0]$_DFFE_PN1N_  (.D(_031_),
    .Q(\even_0.counter[0] ),
    .SET_B(net6),
    .CLK(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__dfrtp_1 \even_0.counter[1]$_DFFE_PN0N_  (.D(_030_),
    .Q(\even_0.counter[1] ),
    .RESET_B(net6),
    .CLK(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__dfrtp_1 \even_0.counter[2]$_DFFE_PN0N_  (.D(_032_),
    .Q(\even_0.counter[2] ),
    .RESET_B(net6),
    .CLK(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__dfstp_1 \even_0.out_counter$_DFFE_PN1P_  (.D(_033_),
    .Q(\even_0.out_counter ),
    .SET_B(net6),
    .CLK(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__buf_1 input1 (.A(N[0]),
    .X(net1));
 sky130_fd_sc_hd__buf_1 input2 (.A(N[1]),
    .X(net2));
 sky130_fd_sc_hd__buf_1 input3 (.A(N[2]),
    .X(net3));
 sky130_fd_sc_hd__buf_1 input4 (.A(resetb),
    .X(net4));
 sky130_fd_sc_hd__dfrtn_1 \odd_0.counter2[0]$_DFFE_NN0P_  (.D(_025_),
    .Q(\odd_0.counter2[0] ),
    .RESET_B(net6),
    .CLK_N(clknet_1_0__leaf_in_regs));
 sky130_fd_sc_hd__dfstp_1 \odd_0.counter2[1]$_DFFE_NN1P_  (.D(_024_),
    .Q(\odd_0.counter2[1] ),
    .SET_B(net6),
    .CLK(net9));
 sky130_fd_sc_hd__dfrtn_1 \odd_0.counter2[2]$_DFFE_NN0P_  (.D(_037_),
    .Q(\odd_0.counter2[2] ),
    .RESET_B(net6),
    .CLK_N(clknet_1_0__leaf_in_regs));
 sky130_fd_sc_hd__dfrtp_1 \odd_0.counter[0]$_DFFE_PN0P_  (.D(_027_),
    .Q(\odd_0.counter[0] ),
    .RESET_B(net6),
    .CLK(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__dfstp_1 \odd_0.counter[1]$_DFFE_PN1P_  (.D(_026_),
    .Q(\odd_0.counter[1] ),
    .SET_B(net6),
    .CLK(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__dfrtp_1 \odd_0.counter[2]$_DFFE_PN0P_  (.D(_035_),
    .Q(\odd_0.counter[2] ),
    .RESET_B(net6),
    .CLK(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__dfrtn_1 \odd_0.initial_begin[0]$_DFFE_NN0P_  (.D(_029_),
    .Q(\odd_0.initial_begin[0] ),
    .RESET_B(net6),
    .CLK_N(clknet_1_0__leaf_in_regs));
 sky130_fd_sc_hd__dfstp_1 \odd_0.initial_begin[1]$_DFFE_NN1P_  (.D(_028_),
    .Q(\odd_0.initial_begin[1] ),
    .SET_B(net6),
    .CLK(net8));
 sky130_fd_sc_hd__dfrtn_1 \odd_0.initial_begin[2]$_DFFE_NN0P_  (.D(_034_),
    .Q(\odd_0.initial_begin[2] ),
    .RESET_B(net6),
    .CLK_N(clknet_1_0__leaf_in_regs));
 sky130_fd_sc_hd__dfxtp_1 \odd_0.old_N[0]$_DFF_P_  (.D(\even_0.N[0] ),
    .Q(\odd_0.old_N[0] ),
    .CLK(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__dfxtp_1 \odd_0.old_N[1]$_DFF_P_  (.D(\even_0.N[1] ),
    .Q(\odd_0.old_N[1] ),
    .CLK(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__dfxtp_1 \odd_0.old_N[2]$_DFF_P_  (.D(\even_0.N[2] ),
    .Q(\odd_0.old_N[2] ),
    .CLK(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__dfstp_1 \odd_0.out_counter$_DFFE_PN1P_  (.D(_039_),
    .Q(\odd_0.out_counter ),
    .SET_B(net6),
    .CLK(clknet_1_0__leaf_in_regs));
 sky130_fd_sc_hd__dfstp_1 \odd_0.out_counter2$_DFFE_NN1P_  (.D(_036_),
    .Q(\odd_0.out_counter2 ),
    .SET_B(net6),
    .CLK(net7));
 sky130_fd_sc_hd__dfrtp_1 \odd_0.rst_pulse$_DFFE_PN0P_  (.D(_038_),
    .Q(\odd_0.rst_pulse ),
    .RESET_B(net6),
    .CLK(clknet_1_1__leaf_in_regs));
 sky130_fd_sc_hd__buf_1 output5 (.A(net5),
    .X(out));
 sky130_fd_sc_hd__buf_4 place6 (.A(net4),
    .X(net6));
 sky130_fd_sc_hd__dfrtp_1 \syncN[0]$_DFF_PN0_  (.D(\syncNp[0] ),
    .Q(\even_0.N[0] ),
    .RESET_B(net6),
    .CLK(net5));
 sky130_fd_sc_hd__dfstp_1 \syncN[1]$_DFF_PN1_  (.D(\syncNp[1] ),
    .Q(\even_0.N[1] ),
    .SET_B(net6),
    .CLK(net5));
 sky130_fd_sc_hd__dfrtp_1 \syncN[2]$_DFF_PN0_  (.D(\syncNp[2] ),
    .Q(\even_0.N[2] ),
    .RESET_B(net6),
    .CLK(net5));
 sky130_fd_sc_hd__dfrtp_1 \syncNp[0]$_DFF_PN0_  (.D(net1),
    .Q(\syncNp[0] ),
    .RESET_B(net6),
    .CLK(net5));
 sky130_fd_sc_hd__dfstp_1 \syncNp[1]$_DFF_PN1_  (.D(net2),
    .Q(\syncNp[1] ),
    .SET_B(net6),
    .CLK(net5));
 sky130_fd_sc_hd__dfrtp_1 \syncNp[2]$_DFF_PN0_  (.D(net3),
    .Q(\syncNp[2] ),
    .RESET_B(net6),
    .CLK(net5));
endmodule
