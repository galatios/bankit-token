module bankit::bankit;

use sui::coin;
use sui::url;

public struct BANKIT has drop {}

fun init(witness: BANKIT, ctx: &mut TxContext) {
    let (mut treasury, metadata) = coin::create_currency(
        witness,
        9,
        b"BANKIT",
        b"bankit",
        b"bankit - playful trading game token. Unlimited inflationary supply, no cap.",
        option::some(url::new_unsafe_from_bytes(b"https://raw.githubusercontent.com/galatios/bankit-token/main/bankit.png")),
        ctx,
    );
    let coin = coin::mint(&mut treasury, 1_000_000_000_000_000_000, ctx);
    transfer::public_freeze_object(metadata);
    transfer::public_transfer(coin, ctx.sender());
    transfer::public_transfer(treasury, ctx.sender());
}

public entry fun batch_mint(
    treasury: &mut coin::TreasuryCap<BANKIT>,
    recipients: vector<address>,
    amount: u64,
    ctx: &mut TxContext,
) {
    assert!(recipients.length() <= 25, 1);
    let mut i = 0;
    while (i < recipients.length()) {
        let coin = coin::mint(treasury, amount, ctx);
        transfer::public_transfer(coin, recipients[i]);
        i = i + 1;
    }
}

public entry fun batch_mint_amounts(
    treasury: &mut coin::TreasuryCap<BANKIT>,
    recipients: vector<address>,
    amounts: vector<u64>,
    ctx: &mut TxContext,
) {
    assert!(recipients.length() == amounts.length(), 0);
    assert!(recipients.length() <= 25, 1);
    let mut i = 0;
    while (i < recipients.length()) {
        let coin = coin::mint(treasury, amounts[i], ctx);
        transfer::public_transfer(coin, recipients[i]);
        i = i + 1;
    }
}
