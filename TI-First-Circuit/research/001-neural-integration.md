# Research Note 001 - Neural Integration and Selective Retention

**Date:** 8 December 2026

## Objective

I am exploring how biological neural mechanisms can be translated into mathematical models and eventually electronic circuits.

## What I explored

- AMPA and NMDA receptors.
- Calcium-dependent synaptic plasticity.
- Long-term potentiation and depression.
- Capacitors, resistors and neuronal membrane behaviour.
- Temporal summation and signal retention.

## Mathematical foundations

The time constant of an RC circuit is:

`τ = RC`

Increasing resistance or capacitance increases the time constant, allowing voltage changes to persist for longer.

A simplified model for accumulating incoming signals is:

`S[t] = αS[t-1] + w[t]x[t]`

Where α represents the retention factor and w represents the influence of an incoming signal.

## My reasoning

Increasing the retention factor may allow a system to accumulate information over longer periods. However, this could also cause irrelevant signals and noise to accumulate.

I am interested in exploring whether selective weighting can address this limitation without compromising the integration of useful signals.

## Next experiment

Compare three computational models:

1. Fast signal decay.
2. Slow signal decay.
3. Slow signal decay with selective input weighting.

Evaluate their responses to meaningful inputs and noise.

## Current limitations

This is a preliminary theoretical exploration. No biological experiments or hardware validation have been conducted. The proposed mechanism requires further literature review and computational testing.