/* <The name of this game>, by <your name goes here>. */

:- dynamic
    i_am_at/1,
    at/2,
    holding/1,
    path/3,
    guard_irritation/1,
    pickupable/1,
    guard_not_alarmed/0,
    wearing_costume/0,

    bait_given/0,
    talked_noticed/1.

:-
    retractall(at(_, _)),
    retractall(i_am_at(_)),
    retractall(alive(_)).

/* equipment */
equipment :-
    write("As you search through your pockets you find: "), nl,
    list_inventory, nl.

equipment :-
        write('Your pockets are empty.'), nl.

list_inventory :-
    holding(Item),
    write('- '), write(Item), write(' '), nl,
    fail.

list_inventory.

move(Location) :-
    i_am_at(Current),
    retract(i_am_at(Current)),
    assert(i_am_at(Location)),
    !, nl.

/* Increment guard irriation meter*/
guard_irritation(0).
increment(N) :-
    retract(guard_irritation(N)),
    NewN is N + 1,
    assert(guard_irritation(NewN)).

/* Defining object usage */
usable(What, On) :-
    holding(What),
    at(On, Here),
    i_am_at(Here).

/* Checking if person is at the place*/
can_talk(Who) :-
    at(Who, Here),
    i_am_at(Here).

/* These rules describe how to pick up an object. */

take(X) :-
        holding(X),
        write('You''re already holding it!'),
        !, nl.

take(X) :-
        i_am_at(Place),
        pickupable(X),
        at(X, Place),
        retract(at(X, Place)),
        assert(holding(X)), nl,
        write('You got a '),
        ansi_format([bold, fg(cyan)], X, []),
        !, nl.

/* Allows items like keys to be hidden inside other objects.
For example a key might be in a chest and won't be obviously listed with the look command*/
take(X) :-
        i_am_at(Place),
        pickupable(X),
        at(Container, Place),
        at(X, Container),
        retract(at(X, Container)),
        assert(holding(X)), nl,
        write('You got a '),
        ansi_format([bold, fg(cyan)], X, []),
        !, nl.

take(_) :-
        write('I can''t pick that up.'),
        nl.


/* These rules describe how to put down an object. */

drop(X) :-
        holding(X),
        i_am_at(Place),
        retract(holding(X)),
        assert(at(X, Place)),
        write('You dropped a '),
        ansi_format([bold, fg(cyan)], X, []),
        !, nl.

drop(_) :-
        write('You aren''t holding it!'),
        nl.

/* Giving objects to NPC */

give(Object, Person) :-
    holding(Object),
    at(Person, Place),
    i_am_at(Place),
    retract(holding(Object)),
    assert(bait_given),
    ansi_format([bold, fg(cyan)], Object, []),
    write(' given.'), !, nl.

inventory :-
    holding(X),
    write(X),
    nl,
    fail.


/* These rules define the direction letters as calls to go/1. */

n :- go(n).

s :- go(s).

e :- go(e).

w :- go(w).

u :- go(u).

d :- go(d).

skip :-
    assert(holding(a)),
    assert(holding(b)),
    assert(holding(c)).
/* This rule tells how to move in a given direction. */

go(Direction) :-
        i_am_at(Here),
        path(Here, Direction, There),
        (   There = elevator_room ->
            (   holding(a),
                holding(b),
                holding(c) ->
                        write("Having found all three missing parts of the elevator, you're finally getting ready to get out of this place.
Getting closer you notice the dimly lit lights in the elevator room, and a guard rapidly approaching you.
''OI, WHAT ARE YOU DOING HERE? THIS PLACE IS OFF LIMITS, WE'VE GOT A PRISONER TRYING TO ESCAPE!''"), nl, nl,
                        (holding(necklace) ->
                            write("You''re startled by the unexpected encounter, but quickly you remember the sharktooth necklace you''ve found back at the prison.
Upon showing it to the guard, you can see that he''s clearly impressed.
''Wow it really is an honor sir, we don''t have many warriors around anymore, you can go right through!''
Evading a close call, you go past the guard, standing before the elevator you take out all the parts you've collected and get to repairing.
Assembling the ancient elevator was no easy feat, but after some work, you''ve managed to finish it
You step into the elevator and start moving, you see the entirety of the underwater city pass you by.
Finally you get to the surface, you're no longer in the accursed water.
You decide to go back to your home, you're exhausted, but you know one thing for sure:
You will not be going fishing for a good while.
THE END - Elevator ending"), nl,
                            halt
                            ;   
                            write("You start trembling, why was this guard here? Why now of all times?
The guard is staring holes through you and finally yells out:
'WAIT A MINUTE, YOU'RE NOT A FISH ARE YOU! YOU'RE COMING WITH ME TO THE KING!'
Hopeless, you get dragged by the guard into the king's chambers. You think to yourself, 'Is it finally the end?'"),
                            retract(i_am_at(Here)),
                            assert(i_am_at(kings_chambers)),
                            !, look
                        )
                        ;  
                        write("not have all") ,
                        retract(i_am_at(Here)),
                        assert(i_am_at(There)),
                        !, look
                )
                ;
                retract(i_am_at(Here)),
                assert(i_am_at(There)),
                !, look

        ).


go(_) :-
        write('You can''t go that way.').


/* This rule tells how to look about you. */

look :-
        i_am_at(Place),
        describe(Place),
        nl,
        notice_objects_at(Place), nl,
        notice_paths_from(Place),
        nl.


/* These rules set up a loop to mention all the objects
   in your vicinity. */

notice_objects_at(Place) :-
        at(X, Place),
        write('There is a '), ansi_format([fg(cyan)], X, []), write(' here.'), nl,
        fail.

notice_objects_at(_).


notice_paths_from(Place) :-
    % ansi_format([fg('#CF97D7')], 'Possible paths:', []), nl,
    write('Possible paths: '), nl,
    search_for_paths(Place), nl.

notice_paths_from(_).

search_for_paths(Place) :-
    path(Place, Direction, Location),
    % ansi_format([fg(yellow)], Direction, []),
    ansi_format([bold, fg(white)], Direction, []),
    write(' '),
    % write(Direction),
    write(' '),
    ansi_format([fg('#CF97D7')], Location, []), nl, fail.

/* This rule tells how to die. */

die :-
        finish.


/* Under UNIX, the "halt." command quits Prolog but does not
   remove the output window. On a PC, however, the window
   disappears before the final output can be seen. Hence this
   routine requests the user to perform the final "halt." */

finish :-
        nl,
        write('The game is over. Please enter the "halt." command.'),
        nl.


/* This rule just writes out game instructions. */

instructions :-
        nl,
        write('Enter commands using standard Prolog syntax.'), nl,
        write('Available commands are:'), nl,
        write('start.                   -- to start the game.'), nl,
        write('n.  s.  e.  w. u. d.     -- to go in that direction.'), nl,
        write('take(Object).            -- to pick up an object.'), nl,
        write('drop(Object).            -- to put down an object.'), nl,
        write('look.                    -- to look around you again.'), nl,
        write('talk(Who).               -- talk to someone'), nl,
        write('say(What)                -- say something'), nl,
        write('inspect(What).           -- get a closer description'), nl,
        write('use(What, On what)       -- use item on something'), nl,
        write('instructions.            -- to see this message again.'), nl,
        write('equipment.               -- to list all items that you are holding '), nl,
        write('halt.              -     - to end the game and quit.'), nl,
        nl.


/* This rule prints out instructions and tells where you are. */

start :-
        instructions,
        look.

/* Start location */
i_am_at(cell).

/* Usable items*/

use(key, door) :-
    usable(key, door),
    assert(path(cell, n, corridor)),
    assert(path(corridor, s, cell)),
    write('The door unlocks.'), !.

use(costume, _) :-
    holding(costume),
    assert(wearing_costume),
    write('
    It'' a tight fit but you manage to put it on.
    '), !.

use(fishing_rod, trash_pile) :-
    usable(fishing_rod, trash_pile),
    talked_noticed(lever),
    maybe -> write('You go it down.'),assert(at(lever, junkyard)), assert(pickupable(lever)), take(lever);
    \+talked_noticed(lever),
    write('You were too weak and your aim isn''t that great, you must lock in and use some force and focus. Try again'),
    assert(talked_noticed(lever));
    write('try again'),
    nl, !.

use(_, _) :-
    write('Can''t use that here').

/* Paths */
path(corridor, n, abandoned_cell).
path(abandoned_cell, s, corridor).

path(corridor, w, staircase).
path(staircase, e, corridor).

path(staircase, u, ground_floor).
path(ground_floor, d, staircase).

path(ground_floor, e, kitchen).
path(kitchen, w, ground_floor).

path(kitchen, n, streets).
path(streets, s, kitchen).

    /* streets locations */

path(streets, w, junkyard).
path(junkyard, e, streets).

path(streets, n, market).
path(market, s, streets).

path(streets, e, outskirts).
path(outskirts, w, streets).

    /* market locations */

path(market, n, mechanic_shop).
path(mechanic_shop, s, market).

path(market, w, human_food_shop).
path(human_food_shop, e, market).

path(market, e, jewelery_shop).
path(jewelery_shop, w, market).

    /* path to exit */

path(outskirts, n, elevator_room).
path(elevator_room, s, outskirts).

path(elevator_room, n, elevator).
path(elevator, s, elevator_room).

path(elevator, u, outside).

/* Pickupables*/
pickupable(fishing_rod).
pickupable(costume).
% rope
% energy source
% lever

/* Npc locations */
at(guard, cell).

at(mechanic, mechanic_shop).
at(fancy_jeweler, jewelery_shop).
at(shady_dealer, human_food_shop).

at(king, kings_chambers).

/* Item locations */

at(door, cell).
at(key, guard).
at(painting, cell).
at(painting, corridor).

at(chest, staircase).
at(costume, chest).
at(fishing_rod, chest).

at(skeleton, abandoned_cell).

at(cabinet, kitchen).
at(bait, cabinet).
at(tables, kitchen).
at(shelves, kitchen).
at(toolbox, kitchen).
at(rope, toolbox).


at(energy_source, mechanic).
at(lever, junkyard).
at(rope, kitchen).

at(trash_pile, junkyard).
at(lever, trash_pile).

/* Dialogues*/

talk(guard) :-
    can_talk(guard),
    guard_irritation(N),
    N = 0,
    increment(N),
    write('
    Don''t talk to me. I''m busy keeping watch. These damn sharks can show up at any moment.
    '), nl, !.

talk(shady_dealer).


talk(mechanic) :-
    talked_noticed(mechanic),
    bait_given,
    write('wowa'),
    assert(at(energy_source, mechanic)),
    assert(pickupable(energy_source)),
    take(energy_source), nl, !.

talk(mechanic):-
    talked_noticed(mechanic),
    write('lame'), nl, !.

talk(mechanic) :-
    write('Give me strawberry bait and i''ll see what i can do'),
    assert(talked_noticed(mechanic)),
    nl, !.


talk(fancy_jeweler) :-
    write('
    You can''t afford anything in this shop. Get out. >:(').

talk(king) :-
    write("
    'Ah so you''re the rumored human criminal I''ve heard about, not only have you killed thousands of ours, but now you're trying to escape as well?
    HA, well it's time to stop your little charade!'
    You start pleading to the king that you had no idea that fish were sentient,  had families and communities. 
    'My eyes have been opened! I've learned so much since coming here! I would never kill fish again!'
    'Oh?' -the King grunts 'Let's put that to the test then, I'll ask you three questions, miss even one, and you won't like what happens next!'
    You have just been given a once in a lifetime chance, don't mess it up.
    "), nl,
    quiz.

talk(_) :-
    write('Can''t talk right now').

/* Say events */

say(shark) :-
    i_am_at(cell),
    \+ pickupable(key),
    write('
    The guard, hearing danger of sharks, suddenly puffs up to several times his original size. He is now firmly
    stuck in the corridor between prison bars from both sides. You notice that the key is now within your reach.'), nl,
    assert(pickupable(key)), !.

say(energy_source).
say(cake).

say(_) :-
    write('It had no effect.').

/* Item/Object descriptions */

/* Makes specifying location not required in every inspect.*/
inspect(X) :-
    i_am_at(Here),
    \+ (at(X, Here); holding(X)),
    write('
    Can''t inspect that.
    '), !.

inspect(guard) :-
    write('
    It seems to be a pufferfish warrior. You wonder how large he gets when in danger.
    On one of his fins hangs a key. He seems very anxious, maybe you could say something to distract him.
    '), nl, !.

inspect(guard) :-
    pickupable(key),
    write('
    The guard can''t stop being mad at you and thus can''t shrink no matter how much he tries.
    '), nl, !.

inspect(door) :-
    path(cell, n, corridor),
    write('
    It''s open.
    '), nl, !.

inspect(door) :-
    write('
    The door is locked. There is a padlock keeping it in place.
    '), nl, !.

inspect(painting) :-
    i_am_at(corridor),
    write('
    You take a closer look at the painting.
    A meticulously crafted painting portraying a battle of various fish against sharks.
    The army stands united under the command of the fish prince fighting bravely in the frontlines.
    The day marks a new era in fish history.

    The great shark war 1986, Leonardo da Fin-ci.
    '), nl, !.

inspect(painting) :-
    i_am_at(cell),
    write('
    A painting covers the wall outside your cell. You can spot some sharks,
    but you''d have to get closer to see more details.
    '), nl, !.

inspect(skeleton) :-
    i_am_at(abandoned_cell),
    assert(pickupable(note)),
    assert(pickupable(schemat)),
    assert(at(note, abandoned_cell)),
    assert(at(schemat, abandoned_cell)),
    write('
    It''s a human skeleton.
    It seems to be laying here for a while
    It has rusty helmet that''s stuck to the body.
    On closer inspection you see some kind of '),
    ansi_format([fg(cyan)], 'schemat', []),
    write(' and an old crumpled '),
    ansi_format([fg(cyan)], 'note', []),
    write(' in it''s stomach'), nl, !.

inspect(schemat).
inspect(note).

inspect(chest) :-
    write('
    A big metal chest. Inside you find what might be the prisoners'' belongings. You notice your fishing rod and
    a fish costume. Was one of the prisoners impersonating someone?
    '), nl, !.

inspect(cabinet) :-
    assert(pickupable(bait)),
    write('
    The fancy cabinet is filled with your strawberry flavoured bait. You''re happy knowing it''s a hit among the fish.
    '), nl, !.

inspect(tables) :-
    write('
    The tables haven''t been used it a while. It looks like whoever was here left suddenly.
    '), nl, !.

inspect(shelves) :-
    write('
    Multiple cooking utensils lie on the shelves. You notice the old spoon you lost at the pond a few years ago.
    '), nl, !.

inspect(toolbox) :-
    write('
    Inside you find multiple knives, hammers, ropes and other tools. This might be useful later.
    '), nl, !.

inspect(mechanic) :-
    write('
    Really strong fish.
    As you look closer you notice his muscles moving under his skin with every subtle move.
    He has tools sticking out of his belt.
    ').

inspect(fancy_jeweler) :-
    write('
    Very shiny fish.
    He constantly eyes you up and down as if you''re here to steal his goods.
    He looks very pretentious with some gold scales implants and ton of jewelery on himself.
    '), nl.

inspect(shady_dealer) :-
    write('
    Looking at this fish gives you feeling of uneasiness.
    She has wide uncanny smile and smears of what seems to be cake on her face.
    You begin to wonder if the food is human''s or from human.
    '), nl.

inspect(rope) :-
    write('
    Long sturdy rope, perfect for lifting heavy machinery.
    '), nl, !.

inspect(lever) :-
    holding(lever),
    write('
    Comically large lever, no wonder it was so hard to get it down
    '), nl, !.

inspect(lever) :-
    write('
    Shiny lever, it seams really big
    '), nl, !.

inspect(energy_source) :-
    write('
    Old acumulator, no one here uses them anymore it''s a relic of the past perfect for ancient elevator
    '), nl, !.

/* Room descriptions*/

describe(cell) :-
    write('
    A damp underwater cell. Not even a bed inside. You hear muffled echoes filling the silence.
    Behind the bars stands, or rather swims, a guard.
    '), nl.

describe(corridor) :-
    write('
    The guard is firmly stuck in the narrow corridor.
    There is a cell north and a door to your west.
    '), nl.

describe(abandoned_cell) :-
    write('
    The door to this cell are demolished as if something big crashed into them.
    It explaines why it''s out of use and open.
    There is a human '),
    ansi_format([fg(magenta)], 'skeleton', []),
    write(' near the wall, something''s sticking out of its stomach.
    '), nl.

describe(staircase) :-
    write('
    A staircase. It continues further up than you can see.
    '), nl.

describe(ground_floor) :-
    write('
    A grand hall. You stand on a red carpet in a luxurious, brightly lit room.
    The walls are filled with multiple pictures of who you assume to be previous kings.
    On your west there is a massive golden door decorated with beautiful patterns.

    Opposite it is a regular door.
    ').

describe(kitchen) :-
    write('
    An empty kitchen filled with various bugs, worms and other yummy fish food.
    '), nl.

describe(streets) :-
    write('
    Normal fishy street.
    '), nl.

describe(market) :-
    write('
    You found yourself at a market.
    There are many merchant''s booths filled with a variety of things that you''ve never seen before.
    You see a mechanic vendor at the end of an alley, he might have what you''ve been looking for.
    Along the road you see fancy jewelery shop and a supermarket with signboard that says '),
    ansi_format([bold, fg(red)], 'human food', []),
    write('. '), nl.

describe(mechanic_shop):-
    write('Mechanic shop'), nl.

describe(human_food_shop):-
    write('Human food shop'), nl.

describe(jewelery_shop):-
    write('Jewelery shop'), nl.


describe(junkyard) :-
    write('
    With a ginormous '),
    ansi_format([fg(magenta)], 'pile of rubbish', []),
    write(' you can see something''s shining on the very far tip of this mountain.
    '), nl.

describe(elevator) :-
    write('
    You come closer to check out the out of place elevator, it has seen better days, that''s for sure. 
    You find mulitple parts missing, it seems hopeless that this old piece of junk could ever work again, and where would it even lead?
    Then it strikes you, sneaking about through the kingdom gained you some precious information. 
    You recognize the elevator as ancient means of transportation that leads to the surface!
    Upon closer examination you notice that mainly the energy source, the lever and the rope are missing.
    Maybe there actually is a way to fix this thing?
    '), nl.

describe(outskirts) :-
    write('
    After straying a bit from the lovely town you reach the silent and barren outskirts. They say a living soul hsan''t walked these roads for years. 
    In the distance you notice a small cottage that stands out in the middle of the nothingness.
    '), nl.

describe(elevator_room) :-
    write('
    You find yourself in an old, desolated room, seemingly lost to time. You look around, but see nothing but trinkets and antiques.
    You''re ready to turn back, but something catches your eye ... an elevator? 
    '), nl.

describe(kings_chambers) :-
    write('
    The golden door opens before you, you weren''t sure what to expect, but this certainly wasn''t it.
    You are now standing before the King himself and his court.
    This lavish chamber with riches beyond your comprehension on full display, will be the place your fate is decided.
    You feel a sense of dread as you understand the weight of the situation you''re in.
    '), nl.

quiz :-
    write('"Let''s start with a simple one shall we?"'), nl,
    question(1, 'What is currently the biggest enemy of fishkind?',
        ['a) Octopuses', 'b) Starfish', 'c) Birds', 'd) Sharks'], d),
    write('"Now let''s see how much attention you''ve paid to our locals..."'), nl, 
    question(2, 'What is fishkind''s favorite bait flavor?',
        ['a) Seaweed', 'b) Banana', 'c) Strawberry', 'd) Apple'], c),
    write('"Now lastly, something about our history..."'), nl, 
    question(3, 'What symbol do fishkind heroes and warriors wear??',
        ['a) A Coral Cane', 'b) A Seaweed Crown', 'c) Mantle', 'd) A Sharktooth necklace'], d),
    write('"Impressive" -  the king nods, "But still don''t you think just letting you off the hook for that would be taking it too far?"
The king seems to be pondering about your fate, suddenly, an idea comes to your mind:
"Over the years, I haven''t just caught fish, but SHARKS too! I can be useful to you, if you let me go, I''ll catch sharks exclusively! Wouldn'' that help you too?"
The king seems troubled by your proposal.
"You raise a good point, but still you''ve committed grave crimes against our kind.
You are to catch sharks exclusively and provide this kingdom with a weekly 10 kilograms of strawberry bait. Understood?"
The king looks at you sternly.
"Yes!"- you answer with fear.
"Good. Remember, break the agreement and we''ll find you. Next time there won''t be a second chance."
The king calls for a carriage, that brings you straight to the surface. You get to the land safely.
You finally return to your home and fall into your bed like a log.
So, when are we going fishing next?
THE END - King ending'), nl, halt.

question(Number, Text, Options, CorrectAnswer) :-
    repeat,
    format('~w. ~w~n', [Number, Text]),
    print_options(Options),
    write('> '),
    read(UserInput),
    normalize_input(UserInput, Answer),
    ( member(Answer, [a,b,c,d]) ->
        ( Answer = CorrectAnswer ->
            true ;
            fail_quiz
        )
    ; write('Invalid choice. Try again.'), nl, fail ).

print_options([]).
print_options([H|T]) :-
    write(H), nl,
    print_options(T).

normalize_input(Raw, Lower) :-
    ( atom(Raw) ->
        downcase_atom(Raw, Lower)
    ; string(Raw) ->
        string_lower(Raw, Str),
        atom_string(Lower, Str)
    ; Lower = ''
    ).

fail_quiz :-
    nl,
    write('The court gasps. The King slams his trident. "Wrong."
    You have just forfeited you final chance at salvation.
    The King''s trident starts emanating light. You can feel your body change.
    You can feel your lungs collapsing, openings opening up on your neck. 
    You lose your fingers and feet. You have now become a fish.
    "How does it feel becoming something you''ve hunted for so long! Enjoy the rest of your life in this kingdom!"
    You have lost, there is nothing to do now but spend the rest of your life as a fish..."
    THE END - Bad ending'), nl,
    halt.