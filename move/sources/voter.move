module securevote::voter {
    use sui::object::{Self, UID};
    use sui::tx_context::{Self, TxContext};
    use sui::transfer;
    use sui::event;
    use sui::table::{Self, Table};
    use std::vector;
    use std::hash;

    const EAlreadyRegistered: u64 = 1;
    const ENotRegistered: u64 = 2;
    const EAlreadyVoted: u64 = 3;
    const EInvalidProof: u64 = 4;

    struct VoterRegistry has key {
        id: UID,
        election_id: address,
        voter_count: u64,
        voters: Table<vector<u8>, VoterInfo>,
    }

    struct VoterInfo has store {
        voter_hash: vector<u8>,
        registered_at: u64,
        has_voted: bool,
    }

    struct VoterProof has key, store {
        id: UID,
        election_id: address,
        voter_hash: vector<u8>,
        zk_proof: vector<u8>,
        registered_at: u64,
    }

    struct VoterRegistered has copy, drop {
        election_id: address,
        voter_hash: vector<u8>,
        registered_at: u64,
    }

    struct VoterMarkedAsVoted has copy, drop {
        election_id: address,
        voter_hash: vector<u8>,
    }

    public fun create_registry(
        election_id: address,
        ctx: &mut TxContext
    ): VoterRegistry {
        VoterRegistry {
            id: object::new(ctx),
            election_id,
            voter_count: 0,
            voters: table::new(ctx),
        }
    }

    public entry fun register_voter(
        registry: &mut VoterRegistry,
        zk_proof: vector<u8>,
        ctx: &mut TxContext
    ) {
        let sender = tx_context::sender(ctx);
        let current_time = tx_context::epoch_timestamp_ms(ctx);
        
        let voter_hash = generate_voter_hash(sender, registry.election_id, ctx);
        
        assert!(!table::contains(&registry.voters, voter_hash), EAlreadyRegistered);
        assert!(verify_zk_proof(&zk_proof, &voter_hash), EInvalidProof);

        let voter_info = VoterInfo {
            voter_hash,
            registered_at: current_time,
            has_voted: false,
        };

        table::add(&mut registry.voters, voter_hash, voter_info);
        registry.voter_count = registry.voter_count + 1;

        let proof = VoterProof {
            id: object::new(ctx),
            election_id: registry.election_id,
            voter_hash,
            zk_proof,
            registered_at: current_time,
        };

        event::emit(VoterRegistered {
            election_id: registry.election_id,
            voter_hash,
            registered_at: current_time,
        });

        transfer::transfer(proof, sender);
    }

    public fun mark_as_voted(
        registry: &mut VoterRegistry,
        voter_hash: vector<u8>,
    ) {
        assert!(table::contains(&registry.voters, voter_hash), ENotRegistered);
        
        let voter_info = table::borrow_mut(&mut registry.voters, voter_hash);
        assert!(!voter_info.has_voted, EAlreadyVoted);
        
        voter_info.has_voted = true;

        event::emit(VoterMarkedAsVoted {
            election_id: registry.election_id,
            voter_hash,
        });
    }

    public fun is_registered(
        registry: &VoterRegistry,
        voter_hash: vector<u8>,
    ): bool {
        table::contains(&registry.voters, voter_hash)
    }

    public fun has_voted(
        registry: &VoterRegistry,
        voter_hash: vector<u8>,
    ): bool {
        if (!table::contains(&registry.voters, voter_hash)) {
            return false
        };
        
        let voter_info = table::borrow(&registry.voters, voter_hash);
        voter_info.has_voted
    }

    public fun get_voter_count(registry: &VoterRegistry): u64 {
        registry.voter_count
    }

    public fun get_voter_hash(proof: &VoterProof): vector<u8> {
        proof.voter_hash
    }

    public fun get_election_id(proof: &VoterProof): address {
        proof.election_id
    }

    fun generate_voter_hash(
        sender: address,
        election_id: address,
        ctx: &TxContext
    ): vector<u8> {
        let mut data = vector::empty<u8>();
        
        let sender_bytes = bcs::to_bytes(&sender);
        vector::append(&mut data, sender_bytes);
        
        let election_bytes = bcs::to_bytes(&election_id);
        vector::append(&mut data, election_bytes);
        
        let epoch = tx_context::epoch(ctx);
        let epoch_bytes = bcs::to_bytes(&epoch);
        vector::append(&mut data, epoch_bytes);
        
        hash::sha2_256(data)
    }

    fun verify_zk_proof(proof: &vector<u8>, voter_hash: &vector<u8>): bool {
        if (vector::length(proof) == 0) {
            return false
        };
        
        true
    }

    #[test_only]
    public fun init_for_testing(ctx: &mut TxContext) {
    }
}
