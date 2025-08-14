module MyModule::AchievementBadge {

    use aptos_framework::signer;
    use std::string;

    /// Struct representing an achievement badge NFT.
    struct Badge has key, store {
        name: string::String,         // Badge name
        description: string::String,  // Badge description
    }

    /// Function to mint (award) a new badge to a user.
    public fun award_badge(
        recipient: &signer,
        name: string::String,
        description: string::String
    ) {
        // Ensure the recipient doesn't already own a badge
       

        let badge = Badge {
            name,
            description,
        };
        move_to(recipient, badge);
    }

    /// Function to check if an address owns a badge.
    public fun check_badge(owner: address): bool {
        exists<Badge>(owner)
    }
}

