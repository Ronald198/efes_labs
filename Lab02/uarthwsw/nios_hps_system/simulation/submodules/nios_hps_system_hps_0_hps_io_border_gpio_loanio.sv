// (C) 2001-2018 Intel Corporation. All rights reserved.
// Your use of Intel Corporation's design tools, logic functions and other 
// software and tools, and its AMPP partner logic functions, and any output 
// files from any of the foregoing (including device programming or simulation 
// files), and any associated documentation or information are expressly subject 
// to the terms and conditions of the Intel Program License Subscription 
// Agreement, Intel FPGA IP License Agreement, or other applicable 
// license agreement, including, without limitation, that your use is for the 
// sole purpose of programming logic devices manufactured by Intel and sold by 
// Intel or its authorized distributors.  Please refer to the applicable 
// agreement for further details.


// $Id: //acds/main/ip/sopc/components/verification/altera_tristate_conduit_bfm/altera_tristate_conduit_bfm.sv.terp#7 $
// $Revision: #7 $
// $Date: 2010/08/05 $
// $Author: klong $
//-----------------------------------------------------------------------------
// =head1 NAME
// altera_conduit_bfm
// =head1 SYNOPSIS
// Bus Functional Model (BFM) for a Standard Conduit BFM
//-----------------------------------------------------------------------------
// =head1 DESCRIPTION
// This is a Bus Functional Model (BFM) for a Standard Conduit Master.
// This BFM sampled the input/bidirection port value or driving user's value to 
// output ports when user call the API.  
// This BFM's HDL is been generated through terp file in Qsys/SOPC Builder.
// Generation parameters:
// output_name:                                       nios_hps_system_hps_0_hps_io_border_gpio_loanio
// role:width:direction:                              gpio_loanio_loanio0_i:29:Output,gpio_loanio_loanio0_oe:29:Input,gpio_loanio_loanio0_o:29:Input,gpio_loanio_loanio1_i:29:Output,gpio_loanio_loanio1_oe:29:Input,gpio_loanio_loanio1_o:29:Input,gpio_loanio_loanio2_i:9:Output,gpio_loanio_loanio2_oe:9:Input,gpio_loanio_loanio2_o:9:Input
// 0
//-----------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module nios_hps_system_hps_0_hps_io_border_gpio_loanio
(
   sig_gpio_loanio_loanio0_i,
   sig_gpio_loanio_loanio0_oe,
   sig_gpio_loanio_loanio0_o,
   sig_gpio_loanio_loanio1_i,
   sig_gpio_loanio_loanio1_oe,
   sig_gpio_loanio_loanio1_o,
   sig_gpio_loanio_loanio2_i,
   sig_gpio_loanio_loanio2_oe,
   sig_gpio_loanio_loanio2_o
);

   //--------------------------------------------------------------------------
   // =head1 PINS 
   // =head2 User defined interface
   //--------------------------------------------------------------------------
   output [28 : 0] sig_gpio_loanio_loanio0_i;
   input [28 : 0] sig_gpio_loanio_loanio0_oe;
   input [28 : 0] sig_gpio_loanio_loanio0_o;
   output [28 : 0] sig_gpio_loanio_loanio1_i;
   input [28 : 0] sig_gpio_loanio_loanio1_oe;
   input [28 : 0] sig_gpio_loanio_loanio1_o;
   output [8 : 0] sig_gpio_loanio_loanio2_i;
   input [8 : 0] sig_gpio_loanio_loanio2_oe;
   input [8 : 0] sig_gpio_loanio_loanio2_o;

   // synthesis translate_off
   import verbosity_pkg::*;
   
   typedef logic [28 : 0] ROLE_gpio_loanio_loanio0_i_t;
   typedef logic [28 : 0] ROLE_gpio_loanio_loanio0_oe_t;
   typedef logic [28 : 0] ROLE_gpio_loanio_loanio0_o_t;
   typedef logic [28 : 0] ROLE_gpio_loanio_loanio1_i_t;
   typedef logic [28 : 0] ROLE_gpio_loanio_loanio1_oe_t;
   typedef logic [28 : 0] ROLE_gpio_loanio_loanio1_o_t;
   typedef logic [8 : 0] ROLE_gpio_loanio_loanio2_i_t;
   typedef logic [8 : 0] ROLE_gpio_loanio_loanio2_oe_t;
   typedef logic [8 : 0] ROLE_gpio_loanio_loanio2_o_t;

   reg [28 : 0] sig_gpio_loanio_loanio0_i_temp;
   reg [28 : 0] sig_gpio_loanio_loanio0_i_out;
   logic [28 : 0] sig_gpio_loanio_loanio0_oe_in;
   logic [28 : 0] sig_gpio_loanio_loanio0_oe_local;
   logic [28 : 0] sig_gpio_loanio_loanio0_o_in;
   logic [28 : 0] sig_gpio_loanio_loanio0_o_local;
   reg [28 : 0] sig_gpio_loanio_loanio1_i_temp;
   reg [28 : 0] sig_gpio_loanio_loanio1_i_out;
   logic [28 : 0] sig_gpio_loanio_loanio1_oe_in;
   logic [28 : 0] sig_gpio_loanio_loanio1_oe_local;
   logic [28 : 0] sig_gpio_loanio_loanio1_o_in;
   logic [28 : 0] sig_gpio_loanio_loanio1_o_local;
   reg [8 : 0] sig_gpio_loanio_loanio2_i_temp;
   reg [8 : 0] sig_gpio_loanio_loanio2_i_out;
   logic [8 : 0] sig_gpio_loanio_loanio2_oe_in;
   logic [8 : 0] sig_gpio_loanio_loanio2_oe_local;
   logic [8 : 0] sig_gpio_loanio_loanio2_o_in;
   logic [8 : 0] sig_gpio_loanio_loanio2_o_local;

   //--------------------------------------------------------------------------
   // =head1 Public Methods API
   // =pod
   // This section describes the public methods in the application programming
   // interface (API). The application program interface provides methods for 
   // a testbench which instantiates, controls and queries state in this BFM 
   // component. Test programs must only use these public access methods and 
   // events to communicate with this BFM component. The API and module pins
   // are the only interfaces of this component that are guaranteed to be
   // stable. The API will be maintained for the life of the product. 
   // While we cannot prevent a test program from directly accessing internal
   // tasks, functions, or data private to the BFM, there is no guarantee that
   // these will be present in the future. In fact, it is best for the user
   // to assume that the underlying implementation of this component can 
   // and will change.
   // =cut
   //--------------------------------------------------------------------------
   
   event signal_input_gpio_loanio_loanio0_oe_change;
   event signal_input_gpio_loanio_loanio0_o_change;
   event signal_input_gpio_loanio_loanio1_oe_change;
   event signal_input_gpio_loanio_loanio1_o_change;
   event signal_input_gpio_loanio_loanio2_oe_change;
   event signal_input_gpio_loanio_loanio2_o_change;
   
   function automatic string get_version();  // public
      // Return BFM version string. For example, version 9.1 sp1 is "9.1sp1" 
      string ret_version = "18.1";
      return ret_version;
   endfunction

   // -------------------------------------------------------
   // gpio_loanio_loanio0_i
   // -------------------------------------------------------

   function automatic void set_gpio_loanio_loanio0_i (
      ROLE_gpio_loanio_loanio0_i_t new_value
   );
      // Drive the new value to gpio_loanio_loanio0_i.
      
      $sformat(message, "%m: method called arg0 %0d", new_value); 
      print(VERBOSITY_DEBUG, message);
      
      sig_gpio_loanio_loanio0_i_temp = new_value;
   endfunction

   // -------------------------------------------------------
   // gpio_loanio_loanio0_oe
   // -------------------------------------------------------
   function automatic ROLE_gpio_loanio_loanio0_oe_t get_gpio_loanio_loanio0_oe();
   
      // Gets the gpio_loanio_loanio0_oe input value.
      $sformat(message, "%m: called get_gpio_loanio_loanio0_oe");
      print(VERBOSITY_DEBUG, message);
      return sig_gpio_loanio_loanio0_oe_in;
      
   endfunction

   // -------------------------------------------------------
   // gpio_loanio_loanio0_o
   // -------------------------------------------------------
   function automatic ROLE_gpio_loanio_loanio0_o_t get_gpio_loanio_loanio0_o();
   
      // Gets the gpio_loanio_loanio0_o input value.
      $sformat(message, "%m: called get_gpio_loanio_loanio0_o");
      print(VERBOSITY_DEBUG, message);
      return sig_gpio_loanio_loanio0_o_in;
      
   endfunction

   // -------------------------------------------------------
   // gpio_loanio_loanio1_i
   // -------------------------------------------------------

   function automatic void set_gpio_loanio_loanio1_i (
      ROLE_gpio_loanio_loanio1_i_t new_value
   );
      // Drive the new value to gpio_loanio_loanio1_i.
      
      $sformat(message, "%m: method called arg0 %0d", new_value); 
      print(VERBOSITY_DEBUG, message);
      
      sig_gpio_loanio_loanio1_i_temp = new_value;
   endfunction

   // -------------------------------------------------------
   // gpio_loanio_loanio1_oe
   // -------------------------------------------------------
   function automatic ROLE_gpio_loanio_loanio1_oe_t get_gpio_loanio_loanio1_oe();
   
      // Gets the gpio_loanio_loanio1_oe input value.
      $sformat(message, "%m: called get_gpio_loanio_loanio1_oe");
      print(VERBOSITY_DEBUG, message);
      return sig_gpio_loanio_loanio1_oe_in;
      
   endfunction

   // -------------------------------------------------------
   // gpio_loanio_loanio1_o
   // -------------------------------------------------------
   function automatic ROLE_gpio_loanio_loanio1_o_t get_gpio_loanio_loanio1_o();
   
      // Gets the gpio_loanio_loanio1_o input value.
      $sformat(message, "%m: called get_gpio_loanio_loanio1_o");
      print(VERBOSITY_DEBUG, message);
      return sig_gpio_loanio_loanio1_o_in;
      
   endfunction

   // -------------------------------------------------------
   // gpio_loanio_loanio2_i
   // -------------------------------------------------------

   function automatic void set_gpio_loanio_loanio2_i (
      ROLE_gpio_loanio_loanio2_i_t new_value
   );
      // Drive the new value to gpio_loanio_loanio2_i.
      
      $sformat(message, "%m: method called arg0 %0d", new_value); 
      print(VERBOSITY_DEBUG, message);
      
      sig_gpio_loanio_loanio2_i_temp = new_value;
   endfunction

   // -------------------------------------------------------
   // gpio_loanio_loanio2_oe
   // -------------------------------------------------------
   function automatic ROLE_gpio_loanio_loanio2_oe_t get_gpio_loanio_loanio2_oe();
   
      // Gets the gpio_loanio_loanio2_oe input value.
      $sformat(message, "%m: called get_gpio_loanio_loanio2_oe");
      print(VERBOSITY_DEBUG, message);
      return sig_gpio_loanio_loanio2_oe_in;
      
   endfunction

   // -------------------------------------------------------
   // gpio_loanio_loanio2_o
   // -------------------------------------------------------
   function automatic ROLE_gpio_loanio_loanio2_o_t get_gpio_loanio_loanio2_o();
   
      // Gets the gpio_loanio_loanio2_o input value.
      $sformat(message, "%m: called get_gpio_loanio_loanio2_o");
      print(VERBOSITY_DEBUG, message);
      return sig_gpio_loanio_loanio2_o_in;
      
   endfunction

   assign sig_gpio_loanio_loanio0_i = sig_gpio_loanio_loanio0_i_temp;
   assign sig_gpio_loanio_loanio0_oe_in = sig_gpio_loanio_loanio0_oe;
   assign sig_gpio_loanio_loanio0_o_in = sig_gpio_loanio_loanio0_o;
   assign sig_gpio_loanio_loanio1_i = sig_gpio_loanio_loanio1_i_temp;
   assign sig_gpio_loanio_loanio1_oe_in = sig_gpio_loanio_loanio1_oe;
   assign sig_gpio_loanio_loanio1_o_in = sig_gpio_loanio_loanio1_o;
   assign sig_gpio_loanio_loanio2_i = sig_gpio_loanio_loanio2_i_temp;
   assign sig_gpio_loanio_loanio2_oe_in = sig_gpio_loanio_loanio2_oe;
   assign sig_gpio_loanio_loanio2_o_in = sig_gpio_loanio_loanio2_o;


   always @(sig_gpio_loanio_loanio0_oe_in) begin
      if (sig_gpio_loanio_loanio0_oe_local != sig_gpio_loanio_loanio0_oe_in)
         -> signal_input_gpio_loanio_loanio0_oe_change;
      sig_gpio_loanio_loanio0_oe_local = sig_gpio_loanio_loanio0_oe_in;
   end
   
   always @(sig_gpio_loanio_loanio0_o_in) begin
      if (sig_gpio_loanio_loanio0_o_local != sig_gpio_loanio_loanio0_o_in)
         -> signal_input_gpio_loanio_loanio0_o_change;
      sig_gpio_loanio_loanio0_o_local = sig_gpio_loanio_loanio0_o_in;
   end
   
   always @(sig_gpio_loanio_loanio1_oe_in) begin
      if (sig_gpio_loanio_loanio1_oe_local != sig_gpio_loanio_loanio1_oe_in)
         -> signal_input_gpio_loanio_loanio1_oe_change;
      sig_gpio_loanio_loanio1_oe_local = sig_gpio_loanio_loanio1_oe_in;
   end
   
   always @(sig_gpio_loanio_loanio1_o_in) begin
      if (sig_gpio_loanio_loanio1_o_local != sig_gpio_loanio_loanio1_o_in)
         -> signal_input_gpio_loanio_loanio1_o_change;
      sig_gpio_loanio_loanio1_o_local = sig_gpio_loanio_loanio1_o_in;
   end
   
   always @(sig_gpio_loanio_loanio2_oe_in) begin
      if (sig_gpio_loanio_loanio2_oe_local != sig_gpio_loanio_loanio2_oe_in)
         -> signal_input_gpio_loanio_loanio2_oe_change;
      sig_gpio_loanio_loanio2_oe_local = sig_gpio_loanio_loanio2_oe_in;
   end
   
   always @(sig_gpio_loanio_loanio2_o_in) begin
      if (sig_gpio_loanio_loanio2_o_local != sig_gpio_loanio_loanio2_o_in)
         -> signal_input_gpio_loanio_loanio2_o_change;
      sig_gpio_loanio_loanio2_o_local = sig_gpio_loanio_loanio2_o_in;
   end
   


// synthesis translate_on

endmodule

