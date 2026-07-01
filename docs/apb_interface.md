# APB3 Interface Specification

## Version

1.0

## Bus Standard

AMBA APB3

## Clock

| Signal | Direction | Description |
| ------ | --------- | ----------- |
| PCLK   | Input     | APB Clock   |

## Reset

| Signal  | Direction | Description      |
| ------- | --------- | ---------------- |
| PRESETn | Input     | Active-Low Reset |

## Inputs

| Signal  | Width | Description       |
| ------- | ----- | ----------------- |
| PSEL    | 1     | Peripheral Select |
| PENABLE | 1     | Enable Phase      |
| PWRITE  | 1     | Write Control     |
| PADDR   | 32    | Address Bus       |
| PWDATA  | 32    | Write Data        |

## Outputs

| Signal  | Width | Description       |
| ------- | ----- | ----------------- |
| PRDATA  | 32    | Read Data         |
| PREADY  | 1     | Transfer Complete |
| PSLVERR | 1     | Error Response    |

---

## Supported Transactions

* Single Read
* Single Write

Burst transfers are not supported in Version 1.

---

## Wait States

Version 1 always responds in one cycle.

PREADY remains HIGH.

---

## Error Handling

Invalid address returns:

* PSLVERR = 1
* PRDATA = 0

---

## Timing

Setup Phase

PSEL = 1

↓

Enable Phase

PENABLE = 1

↓

Transfer Complete

PREADY = 1
