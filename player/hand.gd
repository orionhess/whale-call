class_name Hand

var cards: Array[Card]

var draw_piles: Array[Array]

func draw_from_pile(pile: int) -> Card:
    """
    Draw a card from a specified pile

    Returns card on top (back) of pile
    Returns null if pile does not exist
    Returns null if pile is empty
    """
    if len(draw_piles) < pile:
        return null
    if len(draw_piles[pile]) < 1:
        return null
    return draw_piles[pile].pop_back()

func assign_card_to_pile(card: Card, pile: int) -> int:
    """
    Assign a card to a pile

    Returns the pile on success
    Returns -1 if pile does not exist
    """
    if len(draw_piles) < pile:
        return -1
    draw_piles[pile].push_front(card)
    return pile

func shuffle_pile(pile: int) -> int:
    """
    Shuffle a specified pile

    Returns the pile on success
    Returns -1 if pile does not exist
    """
    if len(draw_piles) < pile:
        return -1
    draw_piles[pile].shuffle()
    return pile