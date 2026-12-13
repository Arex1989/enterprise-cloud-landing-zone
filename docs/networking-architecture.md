# Networking Architecture

## Purpose

This document describes the hub-and-spoke network foundation for the Enterprise Cloud Platform / Landing Zone.

The design provides environment isolation, centralised connectivity and a controlled location for shared network security services.

## Network Model

The platform uses a hub-and-spoke architecture:

```text
                    Hub VNet
          ┌────────────┼────────────┐
          │            │            │
       Dev Spoke    Test Spoke   Prod Spoke