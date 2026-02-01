// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title ISimpleAccountV6
 * @notice Interface for ERC-4337 Account with ZK proof validation
 * @dev Implementation validates Groth16 proofs before executing transactions
 */
interface ISimpleAccountV6 {
    /**
     * @notice Validate UserOperation with ZK proof
     * @param userOp The user operation to validate
     * @param userOpHash Hash of the user operation
     * @param missingAccountFunds Funds to prefund
     * @return validationData 0 for success, 1 for failure
     */
    function validateUserOp(
        UserOperation calldata userOp,
        bytes32 userOpHash,
        uint256 missingAccountFunds
    ) external returns (uint256 validationData);
    
    /**
     * @notice Execute transaction after validation
     * @param dest Target address
     * @param value ETH value
     * @param func Encoded function call
     */
    function execute(
        address dest,
        uint256 value,
        bytes calldata func
    ) external;
}

/**
 * @title IGroth16Verifier
 * @notice Interface for Groth16 proof verification
 */
interface IGroth16Verifier {
    /**
     * @notice Verify a Groth16 proof
     * @param a Proof element A
     * @param b Proof element B
     * @param c Proof element C
     * @param input Public inputs
     * @return True if proof is valid
     */
    function verifyProof(
        uint256[2] memory a,
        uint256[2][2] memory b,
        uint256[2] memory c,
        uint256[2] memory input
    ) external view returns (bool);
}

/**
 * @title ISemaphore
 * @notice Interface for anonymous group signaling
 */
interface ISemaphore {
    function createGroup(uint256 groupId, uint256 depth) external;
    function addMember(uint256 groupId, uint256 identityCommitment) external;
    function signal(
        uint256 groupId,
        uint256 signal,
        uint256 nullifierHash,
        uint256[8] calldata proof
    ) external;
}

struct UserOperation {
    address sender;
    uint256 nonce;
    bytes initCode;
    bytes callData;
    uint256 callGasLimit;
    uint256 verificationGasLimit;
    uint256 preVerificationGas;
    uint256 maxFeePerGas;
    uint256 maxPriorityFeePerGas;
    bytes paymasterAndData;
    bytes signature;
}
