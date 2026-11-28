//============================================================================
//  Williams/Midway Y Unit: Mortal Kombat's Fixed AI Difficulty, which CPU
//  writes of the level word the board replaces
//
//  The game keeps the CPU opponent's level, 0 to 9, in one main RAM word
//  (lvl_wa; tools/yunit_fmoves.py, level_scan). While the option is on, every
//  CPU write of a level (below 10: all the game ever writes there) to that
//  word stores the chosen level instead (rtl/midway_yunit.sv, "Fixed AI
//  difficulty"). `hit` says so for the write being decided.
//
//  One write passes: the attract mode's demo fights keep the game's own level.
//  The game state word (att_wa) is 1 all through the attract mode; the demo's
//  setup writes level 5 to the level word (one write, right after the zero the
//  game-start routine writes first; checked in MAME in all 17 sets), and a
//  real game's start writes the table value for the DIP difficulty (0, 0, 0,
//  3, 4 or 6, never 5: tools/yunit_fmoves.py, demo_scan) in the same state, one
//  frame before the state word turns 4. So a write of 5 while the state word
//  is 1 passes, the rest is pinned. The state word is followed on the main RAM
//  write port (0 until written, and always 0 when the set has no state word
//  address: att_wa = 0, so then nothing passes).
//============================================================================

module yunit_lvlpin
(
	input         clk,
	input         reset,

	input         on,            // the option is on (a level chosen, not the test menu)
	input  [15:0] lvl_wa,        // the level word's main RAM word address (bit address >> 4)
	input  [15:0] att_wa,        // the game state word's, 0: none

	// the CPU write being decided (combinational)
	input         sel_ram,
	input  [15:0] wa,
	input  [15:0] wd,

	// the main RAM write port (registered, one clock per write): the state word follows it
	input         ram_we,
	input  [15:0] ram_wa,
	input  [15:0] ram_wd,

	output        hit            // the write stores the chosen level instead
);

reg [15:0] state = 16'd0;
always @(posedge clk) begin
	if (reset)
		state <= 16'd0;
	else if (ram_we && att_wa != 16'd0 && ram_wa == att_wa)
		state <= ram_wd;
end

wire demo = (state == 16'd1) && (wd == 16'd5);

assign hit = on && sel_ram && (wa == lvl_wa) && (wd < 16'd10) && !demo;

endmodule
