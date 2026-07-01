package aegis_pkg;

    //------------------------------------------------------------
    // Global Parameters
    //------------------------------------------------------------

    parameter int DATA_WIDTH      = 32;
    parameter int ADDR_WIDTH      = 8;
    parameter int SAMPLE_WIDTH    = 12;

    parameter int FIFO_DEPTH      = 16;
    parameter int FIFO_ADDR_WIDTH = 4;

    parameter int WINDOW_SIZE     = 64;

    //------------------------------------------------------------
    // Register Map
    //------------------------------------------------------------

    localparam logic [ADDR_WIDTH-1:0] REG_CONTROL      = 8'h00;
    localparam logic [ADDR_WIDTH-1:0] REG_STATUS       = 8'h04;
    localparam logic [ADDR_WIDTH-1:0] REG_CONFIG       = 8'h08;
    localparam logic [ADDR_WIDTH-1:0] REG_DATA         = 8'h0C;

    localparam logic [ADDR_WIDTH-1:0] REG_THRESHOLD    = 8'h10;
    localparam logic [ADDR_WIDTH-1:0] REG_WINDOW_SIZE  = 8'h14;

    localparam logic [ADDR_WIDTH-1:0] REG_INT_ENABLE   = 8'h18;
    localparam logic [ADDR_WIDTH-1:0] REG_INT_STATUS   = 8'h1C;

    //------------------------------------------------------------
    // Sensor Mode
    //------------------------------------------------------------

    typedef enum logic [1:0]
    {
        SENSOR_MEMS      = 2'd0,
        SENSOR_PRESSURE  = 2'd1,
        SENSOR_TOUCH     = 2'd2,
        SENSOR_ACCEL     = 2'd3
    } sensor_mode_t;

    //------------------------------------------------------------
    // Feature Enable
    //------------------------------------------------------------

    typedef struct packed
    {
        logic rms_enable;
        logic peak_enable;
        logic variance_enable;
        logic zcr_enable;
        logic interrupt_enable;
    } feature_ctrl_t;

    //------------------------------------------------------------
    // Interrupt Sources
    //------------------------------------------------------------

    typedef enum logic [2:0]
    {
        INT_NONE       = 3'd0,
        INT_THRESHOLD  = 3'd1,
        INT_FIFO_FULL  = 3'd2,
        INT_FIFO_EMPTY = 3'd3,
        INT_OVERFLOW   = 3'd4,
        INT_UNDERFLOW  = 3'd5
    } interrupt_t;

endpackage
