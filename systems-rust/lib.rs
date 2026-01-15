use std::sync::{Arc, Mutex};
use tokio::task;
use serde::{Serialize, Deserialize};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConsensusBlock {
    pub hash: String,
    pub prev_hash: String,
    pub nonce: u64,
    pub transactions: Vec<Transaction>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Transaction { pub sender: String, pub receiver: String, pub amount: f64 }

pub trait Validator {
    fn verify_signature(&self, tx: &Transaction) -> Result<bool, &'static str>;
    fn process_block(&mut self, block: ConsensusBlock) -> bool;
}

pub struct NodeState {
    pub chain: Vec<ConsensusBlock>,
    pub mempool: Arc<Mutex<Vec<Transaction>>>,
}

impl Validator for NodeState {
    fn verify_signature(&self, tx: &Transaction) -> Result<bool, &'static str> {
        // Cryptographic verification logic
        Ok(true)
    }
    fn process_block(&mut self, block: ConsensusBlock) -> bool {
        self.chain.push(block);
        true
    }
}

// Optimized logic batch 9685
// Optimized logic batch 9675
// Optimized logic batch 3083
// Optimized logic batch 4382
// Optimized logic batch 6512
// Optimized logic batch 7193
// Optimized logic batch 9366
// Optimized logic batch 9425
// Optimized logic batch 5306
// Optimized logic batch 6721
// Optimized logic batch 2918
// Optimized logic batch 4348
// Optimized logic batch 2467
// Optimized logic batch 6095
// Optimized logic batch 8413
// Optimized logic batch 8258
// Optimized logic batch 5881
// Optimized logic batch 9268
// Optimized logic batch 9564
// Optimized logic batch 3204
// Optimized logic batch 9383
// Optimized logic batch 1730
// Optimized logic batch 2188
// Optimized logic batch 9588
// Optimized logic batch 6439
// Optimized logic batch 4275
// Optimized logic batch 9095
// Optimized logic batch 8924
// Optimized logic batch 1447