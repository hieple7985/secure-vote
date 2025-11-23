module securevote::tally {
    use sui::object::{Self, UID};
    use sui::tx_context::{Self, TxContext};
    use sui::transfer;
    use sui::event;
    use std::string::{Self, String};
    use std::vector;
    use securevote::election::{Self, Election};

    const EElectionNotClosed: u64 = 1;
    const ENotAdmin: u64 = 2;
    const EAlreadyTallied: u64 = 3;
    const EInvalidVoteCount: u64 = 4;

    struct TallyResult has key, store {
        id: UID,
        election_id: address,
        results: vector<CandidateResult>,
        total_votes: u64,
        winner_id: String,
        tallied_at: u64,
        merkle_root: vector<u8>,
    }

    struct CandidateResult has store, copy, drop {
        candidate_id: String,
        vote_count: u64,
        percentage: u64,
    }

    struct VotesTallied has copy, drop {
        election_id: address,
        total_votes: u64,
        winner_id: String,
        tallied_at: u64,
    }

    public entry fun tally_votes(
        election: &mut Election,
        candidate_votes: vector<vector<u8>>,
        vote_counts: vector<u64>,
        merkle_root: vector<u8>,
        ctx: &mut TxContext
    ) {
        let sender = tx_context::sender(ctx);
        let election_id = election::get_election_id(election);
        
        assert!(sender == election::get_admin(election), ENotAdmin);
        assert!(election::get_status(election) == 2, EElectionNotClosed);
        
        let total_votes = election::get_total_votes(election);
        let mut computed_total: u64 = 0;
        let mut i = 0;
        let len = vector::length(&vote_counts);
        
        while (i < len) {
            let count = *vector::borrow(&vote_counts, i);
            computed_total = computed_total + count;
            i = i + 1;
        };
        
        assert!(computed_total == total_votes, EInvalidVoteCount);

        let mut results = vector::empty<CandidateResult>();
        let mut max_votes: u64 = 0;
        let mut winner_id = string::utf8(b"");
        
        i = 0;
        while (i < len) {
            let candidate_id = string::utf8(*vector::borrow(&candidate_votes, i));
            let vote_count = *vector::borrow(&vote_counts, i);
            let percentage = if (total_votes > 0) {
                (vote_count * 10000) / total_votes
            } else {
                0
            };
            
            if (vote_count > max_votes) {
                max_votes = vote_count;
                winner_id = candidate_id;
            };
            
            let result = CandidateResult {
                candidate_id,
                vote_count,
                percentage,
            };
            
            vector::push_back(&mut results, result);
            i = i + 1;
        };

        let current_time = tx_context::epoch_timestamp_ms(ctx);
        
        let tally_result = TallyResult {
            id: object::new(ctx),
            election_id,
            results,
            total_votes,
            winner_id,
            tallied_at: current_time,
            merkle_root,
        };

        election::mark_as_tallied(election, ctx);

        event::emit(VotesTallied {
            election_id,
            total_votes,
            winner_id: tally_result.winner_id,
            tallied_at: current_time,
        });

        transfer::share_object(tally_result);
    }

    public fun get_results(tally: &TallyResult): &vector<CandidateResult> {
        &tally.results
    }

    public fun get_winner_id(tally: &TallyResult): String {
        tally.winner_id
    }

    public fun get_total_votes(tally: &TallyResult): u64 {
        tally.total_votes
    }

    public fun get_merkle_root(tally: &TallyResult): vector<u8> {
        tally.merkle_root
    }

    #[test_only]
    public fun init_for_testing(ctx: &mut TxContext) {
    }
}
