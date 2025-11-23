module securevote::election {
    use sui::object::{Self, UID};
    use sui::tx_context::{Self, TxContext};
    use sui::transfer;
    use sui::event;
    use std::string::{Self, String};
    use std::vector;

    const EInvalidTimeRange: u64 = 1;
    const ENotAdmin: u64 = 2;
    const EElectionNotDraft: u64 = 3;
    const EElectionNotActive: u64 = 4;
    const EElectionNotClosed: u64 = 5;
    const ETooManyCandidates: u64 = 6;
    const EEmptyCandidateName: u64 = 7;

    const STATUS_DRAFT: u8 = 0;
    const STATUS_ACTIVE: u8 = 1;
    const STATUS_CLOSED: u8 = 2;
    const STATUS_TALLIED: u8 = 3;

    const MAX_CANDIDATES: u64 = 50;

    struct Election has key, store {
        id: UID,
        title: String,
        description: String,
        candidates: vector<Candidate>,
        start_time: u64,
        end_time: u64,
        status: u8,
        admin: address,
        total_votes: u64,
        created_at: u64,
    }

    struct Candidate has store, copy, drop {
        id: String,
        name: String,
        description: String,
        image_url: String,
    }

    struct ElectionCreated has copy, drop {
        election_id: address,
        admin: address,
        title: String,
        created_at: u64,
    }

    struct ElectionPublished has copy, drop {
        election_id: address,
        start_time: u64,
        end_time: u64,
    }

    struct ElectionClosed has copy, drop {
        election_id: address,
        total_votes: u64,
        closed_at: u64,
    }

    struct CandidateAdded has copy, drop {
        election_id: address,
        candidate_id: String,
        candidate_name: String,
    }

    public entry fun create_election(
        title: vector<u8>,
        description: vector<u8>,
        start_time: u64,
        end_time: u64,
        ctx: &mut TxContext
    ) {
        assert!(end_time > start_time, EInvalidTimeRange);

        let sender = tx_context::sender(ctx);
        let election_id = object::new(ctx);
        let election_addr = object::uid_to_address(&election_id);
        let current_time = tx_context::epoch_timestamp_ms(ctx);

        let election = Election {
            id: election_id,
            title: string::utf8(title),
            description: string::utf8(description),
            candidates: vector::empty(),
            start_time,
            end_time,
            status: STATUS_DRAFT,
            admin: sender,
            total_votes: 0,
            created_at: current_time,
        };

        event::emit(ElectionCreated {
            election_id: election_addr,
            admin: sender,
            title: election.title,
            created_at: current_time,
        });

        transfer::share_object(election);
    }

    public entry fun add_candidate(
        election: &mut Election,
        candidate_id: vector<u8>,
        name: vector<u8>,
        description: vector<u8>,
        image_url: vector<u8>,
        ctx: &TxContext
    ) {
        assert!(tx_context::sender(ctx) == election.admin, ENotAdmin);
        assert!(election.status == STATUS_DRAFT, EElectionNotDraft);
        assert!(vector::length(&election.candidates) < MAX_CANDIDATES, ETooManyCandidates);
        assert!(vector::length(&name) > 0, EEmptyCandidateName);

        let candidate = Candidate {
            id: string::utf8(candidate_id),
            name: string::utf8(name),
            description: string::utf8(description),
            image_url: string::utf8(image_url),
        };

        vector::push_back(&mut election.candidates, candidate);

        event::emit(CandidateAdded {
            election_id: object::uid_to_address(&election.id),
            candidate_id: string::utf8(candidate_id),
            candidate_name: string::utf8(name),
        });
    }

    public entry fun publish_election(
        election: &mut Election,
        ctx: &TxContext
    ) {
        assert!(tx_context::sender(ctx) == election.admin, ENotAdmin);
        assert!(election.status == STATUS_DRAFT, EElectionNotDraft);
        
        let current_time = tx_context::epoch_timestamp_ms(ctx);
        assert!(election.start_time >= current_time, EInvalidTimeRange);

        election.status = STATUS_ACTIVE;

        event::emit(ElectionPublished {
            election_id: object::uid_to_address(&election.id),
            start_time: election.start_time,
            end_time: election.end_time,
        });
    }

    public entry fun close_election(
        election: &mut Election,
        ctx: &TxContext
    ) {
        assert!(tx_context::sender(ctx) == election.admin, ENotAdmin);
        assert!(election.status == STATUS_ACTIVE, EElectionNotActive);
        
        let current_time = tx_context::epoch_timestamp_ms(ctx);
        assert!(current_time >= election.end_time, EInvalidTimeRange);

        election.status = STATUS_CLOSED;

        event::emit(ElectionClosed {
            election_id: object::uid_to_address(&election.id),
            total_votes: election.total_votes,
            closed_at: current_time,
        });
    }

    public fun increment_vote_count(election: &mut Election) {
        election.total_votes = election.total_votes + 1;
    }

    public fun mark_as_tallied(election: &mut Election, ctx: &TxContext) {
        assert!(tx_context::sender(ctx) == election.admin, ENotAdmin);
        assert!(election.status == STATUS_CLOSED, EElectionNotClosed);
        election.status = STATUS_TALLIED;
    }

    public fun get_election_id(election: &Election): address {
        object::uid_to_address(&election.id)
    }

    public fun get_status(election: &Election): u8 {
        election.status
    }

    public fun get_admin(election: &Election): address {
        election.admin
    }

    public fun get_total_votes(election: &Election): u64 {
        election.total_votes
    }

    public fun is_active(election: &Election, current_time: u64): bool {
        election.status == STATUS_ACTIVE && 
        current_time >= election.start_time && 
        current_time <= election.end_time
    }

    public fun get_candidates(election: &Election): &vector<Candidate> {
        &election.candidates
    }

    #[test_only]
    public fun init_for_testing(ctx: &mut TxContext) {
    }
}
