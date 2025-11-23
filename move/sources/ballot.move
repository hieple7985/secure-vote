module securevote::ballot {
    use sui::object::{Self, UID};
    use sui::tx_context::{Self, TxContext};
    use sui::transfer;
    use sui::event;
    use std::string::{Self, String};
    use securevote::election::{Self, Election};
    use securevote::voter::{Self, VoterRegistry, VoterProof};

    const EElectionNotActive: u64 = 1;
    const ENotRegistered: u64 = 2;
    const EAlreadyVoted: u64 = 3;
    const EInvalidBlobId: u64 = 4;
    const EInvalidElection: u64 = 5;

    struct Ballot has key, store {
        id: UID,
        election_id: address,
        voter_hash: vector<u8>,
        walrus_blob_id: String,
        timestamp: u64,
        proof_of_storage: vector<u8>,
    }

    struct VoteCast has copy, drop {
        ballot_id: address,
        election_id: address,
        voter_hash: vector<u8>,
        walrus_blob_id: String,
        timestamp: u64,
    }

    public entry fun cast_vote(
        election: &mut Election,
        registry: &mut VoterRegistry,
        voter_proof: &VoterProof,
        walrus_blob_id: vector<u8>,
        proof_of_storage: vector<u8>,
        ctx: &mut TxContext
    ) {
        let current_time = tx_context::epoch_timestamp_ms(ctx);
        let election_id = election::get_election_id(election);
        let voter_hash = voter::get_voter_hash(voter_proof);
        
        assert!(election::is_active(election, current_time), EElectionNotActive);
        assert!(voter::get_election_id(voter_proof) == election_id, EInvalidElection);
        assert!(voter::is_registered(registry, voter_hash), ENotRegistered);
        assert!(!voter::has_voted(registry, voter_hash), EAlreadyVoted);
        assert!(vector::length(&walrus_blob_id) > 0, EInvalidBlobId);

        voter::mark_as_voted(registry, voter_hash);
        election::increment_vote_count(election);

        let ballot_id = object::new(ctx);
        let ballot_addr = object::uid_to_address(&ballot_id);

        let ballot = Ballot {
            id: ballot_id,
            election_id,
            voter_hash,
            walrus_blob_id: string::utf8(walrus_blob_id),
            timestamp: current_time,
            proof_of_storage,
        };

        event::emit(VoteCast {
            ballot_id: ballot_addr,
            election_id,
            voter_hash,
            walrus_blob_id: ballot.walrus_blob_id,
            timestamp: current_time,
        });

        transfer::share_object(ballot);
    }

    public fun get_election_id(ballot: &Ballot): address {
        ballot.election_id
    }

    public fun get_voter_hash(ballot: &Ballot): vector<u8> {
        ballot.voter_hash
    }

    public fun get_walrus_blob_id(ballot: &Ballot): String {
        ballot.walrus_blob_id
    }

    public fun get_timestamp(ballot: &Ballot): u64 {
        ballot.timestamp
    }

    #[test_only]
    public fun init_for_testing(ctx: &mut TxContext) {
    }
}
