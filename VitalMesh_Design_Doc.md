# Technical Design Document: VitalMesh AI

## 1. Executive Summary

The **VitalMesh AI** is a next-generation, multi-agent healthcare orchestration system designed to eliminate the "manual dispatch bottleneck" in high-pressure clinical environments. By integrating dynamic staff routing with a Post-Quantum Cryptography (PQC) security fabric, the system ensures that the most qualified clinician is assigned to a patient in real time. All internal communications are routed through A2A (Agent-to-Agent) protocols and shielded by quantum-resistant encryption, future-proofing patient confidentiality against "Harvest Now, Decrypt Later" computing threats.

---

## 2. System Architecture & Components

The system follows a "Secure Sidecar" micro-agent architecture. Every clinical intelligence agent is wrapped in a Q-RAM (Quantum-Resilient Agentic Mesh) proxy to handle cryptographic handshakes before allowing A2A communication.

### Core Agents
* **Clinical Triage Agent (CTA):** Ingests raw patient data directly from the EHR via SHARP-propagated context. It evaluates conditions, observations, and triage vitals to determine required medical specialty and case urgency.
* **Staff Resource Agent (SRA):** Connects to internal hospital HR and scheduling systems using the Model Context Protocol (MCP). It checks real-time clinician availability, certifications, and evaluates current cognitive/patient load.
* **Routing Orchestrator (RO):** The central decision engine that functions as an A2A healthcare agent. It negotiates between the CTA's clinical demand and the SRA's resource supply to finalize assignments.
* **Q-RAM Sidecar (Security Fabric):** A lightweight proxy deployed alongside every agent. It mandates that all A2A communication is established via a hybrid ML-KEM (Kyber) key exchange and authenticated with ML-DSA (Dilithium) digital signatures.

### Architecture Diagram

```mermaid
graph TD
    %% External Inputs
    EHR[(FHIR R4 EHR)] -->|SHARP Context| CTA(Clinical Triage Agent)
    HR[(Hospital HR & Scheduling)] -->|MCP Tools| SRA(Staff Resource Agent)

    %% Core Agents & Sidecars
    subgraph VitalMesh Environment
        CTA --- Q1[Q-RAM Sidecar]
        SRA --- Q2[Q-RAM Sidecar]
        
        Q1 <-->|ML-KEM/ML-DSA Encrypted A2A Tunnel| RO{Routing Orchestrator}
        Q2 <-->|ML-KEM/ML-DSA Encrypted A2A Tunnel| RO
    end

    %% Outputs
    RO -->|Dispatch Assignment| Device[Clinician Mobile Device]
    RO -->|Signed Provenance| EHR
    
    classDef secure fill:#e8f4f8,stroke:#2b6cb0,stroke-width:2px;
    class Q1,Q2,RO secure;

