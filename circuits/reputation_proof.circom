pragma circom 2.1.0;

include "circomlib/circuits/poseidon.circom";
include "circomlib/circuits/comparators.circom";

/**
 * ReputationProof - Prove reputation >= threshold without revealing exact value
 * 
 * Public inputs:
 *   - threshold: minimum reputation required
 *   - commitment: Poseidon(secret) identity commitment
 * 
 * Private inputs:
 *   - secret: agent's secret key
 *   - reputation: agent's actual reputation score
 */
template ReputationProof() {
    // Private inputs (witness)
    signal input secret;
    signal input reputation;
    
    // Public inputs
    signal input threshold;
    
    // Public output
    signal output commitment;
    
    // 1. Compute identity commitment = Poseidon(secret)
    component poseidon = Poseidon(1);
    poseidon.inputs[0] <== secret;
    commitment <== poseidon.out;
    
    // 2. Verify reputation >= threshold
    component gte = GreaterEqThan(32);
    gte.in[0] <== reputation;
    gte.in[1] <== threshold;
    gte.out === 1;
}

component main {public [threshold]} = ReputationProof();
