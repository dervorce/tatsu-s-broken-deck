local deck = SMODS.Back {
    loc_txt = { name = 'Broken Deck', text = { 'Start run with 26 random cards', 'removed from deck', '{C:blue}-1{} hand every round' } },
    key = "brokendeck",
    atlas = 'Joker',
    config = { hands = -1 },
    prefix_config = { atlas = false },
    pos = G.P_CENTERS.j_half.pos,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                local to_destroy = {}
                pseudoshuffle(G.playing_cards, 'brokendeck')
                for i = 1, 26 do
                    to_destroy[i] = G.playing_cards[i]
                end
                SMODS.destroy_cards(to_destroy, true, true)
                return true
            end
        }))
    end
}
