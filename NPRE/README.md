# Network Packet Routing Engine Using Verilog

## Overview

This project implements a simple **Network Packet Routing Engine** using Verilog HDL.

The routing engine receives a packet containing a destination address and determines the appropriate output port using a routing table.

The design demonstrates fundamental concepts of packet processing and hardware-based network routing.

## Features

* Verilog HDL implementation
* 4 output ports
* Destination-based packet routing
* Routing table
* Packet valid signal
* Packet ready signal
* Packet forwarding
* Drop/unreachable packet handling
* Synchronous design
* Testbench included
* Simulation expected output included

## Architecture

```text
                     Input Packet
                          |
                          v
                 +----------------+
                 | Packet Parser  |
                 +----------------+
                          |
                          v
                 +----------------+
                 | Routing Table  |
                 +----------------+
                          |
             +------------+------------+
             |            |            |
             v            v            v
          Port 0       Port 1       Port 2
                          |
                          v
                       Port 3
```

## Packet Format

The packet used in this project is 32 bits:

```text
31                 24 23                     0
+--------------------+------------------------+
| Destination Addr   |       Payload          |
+--------------------+------------------------+
        8 bits                 24 bits
```

The upper 8 bits contain the destination address.

The lower 24 bits contain packet payload data.

## Routing Table

The example routing table is:

| Destination Address | Output Port |
| ------------------- | ----------- |
| `0x10`              | Port 0      |
| `0x20`              | Port 1      |
| `0x30`              | Port 2      |
| `0x40`              | Port 3      |

If the destination does not match any routing-table entry, the packet is dropped.

## Routing Operation

For example:

```text
Packet = 0x10ABCDEF
```

The router extracts:

```text
Destination = 0x10
Payload     = 0xABCDEF
```

The routing table contains:

```text
0x10 → Port 0
```

Therefore:

```text
Port 0 = 0x10ABCDEF
```

## Interface

| Signal         | Direction | Description                    |
| -------------- | --------- | ------------------------------ |
| `clk`          | Input     | Clock                          |
| `reset`        | Input     | Reset                          |
| `packet_valid` | Input     | Indicates valid packet         |
| `packet_data`  | Input     | 32-bit packet                  |
| `port0_data`   | Output    | Packet for port 0              |
| `port1_data`   | Output    | Packet for port 1              |
| `port2_data`   | Output    | Packet for port 2              |
| `port3_data`   | Output    | Packet for port 3              |
| `port0_valid`  | Output    | Port 0 packet valid            |
| `port1_valid`  | Output    | Port 1 packet valid            |
| `port2_valid`  | Output    | Port 2 packet valid            |
| `port3_valid`  | Output    | Port 3 packet valid            |
| `packet_drop`  | Output    | Indicates an unroutable packet |

## Routing Flow

```text
Input Packet
     |
     v
Extract Destination
     |
     v
Search Routing Table
     |
     +--------+--------+--------+--------+
     |        |        |        |        |
    0x10     0x20     0x30     0x40    Other
     |        |        |        |        |
     v        v        v        v        v
   Port 0   Port 1   Port 2   Port 3   DROP
```

## Example Tests

### Test 1

```text
Destination = 0x10
Payload     = 0x123456
```

Expected:

```text
Port 0 = 0x10123456
```

### Test 2

```text
Destination = 0x20
Payload     = 0xABCDEF
```

Expected:

```text
Port 1 = 0x20ABCDEF
```

### Test 3

```text
Destination = 0x30
Payload     = 0x555555
```

Expected:

```text
Port 2 = 0x30555555
```

### Test 4

```text
Destination = 0x40
Payload     = 0xAAAAAA
```

Expected:

```text
Port 3 = 0x40AAAAAA
```

### Test 5

Unknown destination:

```text
Destination = 0x99
```

Expected:

```text
Packet dropped
```

## Simulation

### Compile using Icarus Verilog

```bash
iverilog -o router_sim src/packet_router.v tb/tb_packet_router.v
```

### Run

```bash
vvp router_sim
```

### Waveform

The design can be analyzed using GTKWave.

Important signals include:

```text
clk
reset
packet_valid
packet_data
port0_valid
port1_valid
port2_valid
port3_valid
port0_data
port1_data
port2_data
port3_data
packet_drop
```

## Expected Simulation Output

```text
========================================
Network Packet Routing Engine
========================================

TEST 1
Destination = 10
Expected Port = 0
TEST 1 PASSED

TEST 2
Destination = 20
Expected Port = 1
TEST 2 PASSED

TEST 3
Destination = 30
Expected Port = 2
TEST 3 PASSED

TEST 4
Destination = 40
Expected Port = 3
TEST 4 PASSED

TEST 5
Destination = 99
Expected = PACKET DROP
TEST 5 PASSED

========================================
ALL TESTS PASSED
Simulation Completed
========================================
```

## Applications

Network packet routing hardware is used in:

* Ethernet switches
* Network routers
* Data centers
* Network interface cards
* FPGA networking systems
* Telecommunications equipment
* High-speed packet processors
* Software-defined networking hardware

## Advantages

Hardware packet routing provides:

* Low latency
* High throughput
* Parallel packet processing
* Deterministic routing
* Reduced CPU workload

## Future Improvements

This project can be extended with:

* Larger routing tables
* Longest-prefix matching
* FIFO packet buffers
* Multiple input ports
* Multiple output ports
* Round-robin arbitration
* Packet priority
* VLAN support
* IPv4 routing
* IPv6 routing
* AXI-Stream interface
* CRC checking
* Traffic counters
* FPGA implementation

## Conclusion

This project demonstrates how a basic packet routing engine can be implemented using Verilog HDL. The design extracts the destination address from an incoming packet, searches a routing table, and forwards the packet to the appropriate output port.

It provides a foundation for developing more advanced FPGA-based network switches and routers.

## Author

**Bhavana Charitha**

Verilog HDL project demonstrating hardware-based network packet routing.
