/* <The name of this game>, by <your name goes here>. */

:- dynamic
    i_am_at/1,
    at/2,
    holding/1,
    path/3,
    guard_irritation/1,
    pickupable/1,
    guard_not_alarmed/0,
    wearing_costume/0.

:-
    retractall(at(_, _)),
    retractall(i_am_at(_)),
    retractall(alive(_)).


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
        assert(holding(X)),
        write('OK.'),
        !, nl.

/* Allows items like keys to be hidden inside other objects.
For example a key might be in a chest and won't be obviously listed with the look command*/
take(X) :-
        i_am_at(Place),
        pickupable(X),
        at(Container, Place),
        at(X, Container),
        retract(at(X, Container)),
        assert(holding(X)),
        write('OK.'),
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
        write('OK.'),
        !, nl.

drop(_) :-
        write('You aren''t holding it!'),
        nl.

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


/* This rule tells how to move in a given direction. */

go(Direction) :-
        i_am_at(Here),
        path(Here, Direction, There),
        retract(i_am_at(Here)),
        assert(i_am_at(There)),
        !, look.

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
        write('start.             -- to start the game.'), nl,
        write('n. s. e. w. d. u.  -- to go in that direction.'), nl,
        write('take(Object).      -- to pick up an object.'), nl,
        write('drop(Object).      -- to put down an object.'), nl,
        write('look.              -- to look around you again.'), nl,
        write('talk(Who).         -- talk to someone'), nl,
        write('say(What)          -- say something'), nl,
        write('inspect(What).     -- get a closer description'), nl,
        write('use(What, On what) -- use item on something'), nl,
        write('instructions.      -- to see this message again.'), nl,
        write('halt.              -- to end the game and quit.'), nl,
        nl.


/* This rule prints out instructions and tells where you are. */

start :-
        instructions,
        intro,
        look.

intro :-
    write('
    You wake up with the sun shining on your face. Your cat is still sleeping, curled up in the blanket beside you.
    It''s time to get ready and go fishing.
    '), nl.

/* Start location */
i_am_at(home).

/* Usable items*/
use(fishing_rod, lake) :-
    usable(fishing_rod, lake),
    write('
    It''s a good day. You pull fish after fish with no sign of stopping.
    After a few hours you cast your fishing rod one last time.

    A fish catches instantly but something is wrong. The fish is extremely strong. You fight for several minutes,
    but refusing to let go, you get pulled inside the water.
    '),
    retract(holding(fishing_rod)),
    write('
    You wake up on the floor in a prison. "You''ll stay here until the king has time to deal with your execution" says the guard.
    This is ridiculous how is a fish talking to you? You need to get out of here.
    '),
    assert(path(lake, d, cell)), go(d), retract(path(lake, d, cell)), !.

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
    maybe -> write("hurray"); write("uch").

use(fishing_rod, trash_pile) :-
    usable(fishing_rod, trash_pile),
    maybe -> write("hurray"); write("uch").

use(_, _) :-
    write('Can''t use that here').

/* Paths */
path(home, n, lake).
path(lake, s, home).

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

path(streets, w, junkyard).
path(junkyard, e, streets).

path(streets, e, outskirts).
path(outskirts, w, streets).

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

at(shady_dealer, market).
at(king, kings_chambers).

/* Item locations */
at(lake, lake).
at(fishing_rod, home).
at(cat, home).

at(door, cell).
at(key, guard).
at(painting, cell).
at(painting, corridor).

at(chest, staircase).
at(costume, chest).
at(fishing_rod, chest).

at(skeleton, abandoned_cell).
% at(note, skeleton).
% at(schemat, skeleton).

at(cabinet, kitchen).
at(bait, cabinet).
at(tables, kitchen).
at(shelves, kitchen).
at(toolbox, kitchen).
at(rope, toolbox).


at(energy_source, shady_dealer).
at(lever, junkyard).

at(trash_pile, junkyard).
at(lever, trash_pile).

/* Dialogues*/
talk(cat) :-
    can_talk(cat),
    write('
    "Meooow", it silently meows through sleep. Better not disturb it.'),
    nl, !.

talk(guard) :-
    can_talk(guard),
    pickupable(key),
    write('
    YOU WILL NOT GET AWAY WITH THIS, HUMAN.
    '), nl, !.

talk(guard) :-
    can_talk(guard),
    write('
    Don''t talk to me. I''m busy keeping watch. These damn sharks can show up at any moment.
    '), nl, !.

% I will use this mechanic later, this solution seems better now tho.
% talk(guard) :-
%     can_talk(guard),
%     guard_irritation(N),
%     N = 1,
%     increment(N),
%     write('Talk to me again and you''re fin-ished'), nl, !.

% talk(guard) :-
%     can_talk(guard),
%     guard_irritation(N),
%     N > 1,
%     increment(N),
%     write('I said, DON''T TALK TO ME'), nl, !.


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

say(_) :-
    write('It had no effect.').

/* Item/Object descriptions */

/* Makes specifying location not required in every inspect.*/
inspect(X) :-
    i_am_at(Here),
    \+ at(X, Here),
    write('
    Can''t inspect that.
    '), !.

inspect(cat) :-
    i_am_at(home),
    write('
    It''s an orange cat. It may be a dummy but you still love it.
    '), nl, !.

inspect(fishing_rod) :-
    i_am_at(home),
    write('
    Your trusty fishing rod. You''ll need it today.
    '), nl, !.

inspect(fishing_rod) :-
    write('
    You thought it was gone forever. It''s still as good as new.
    '), nl, !.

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

inspect(chest) :-
    write('
    A big metal chest. Inside you find what might be the prisoners'' belongings. You notice your fishing rod and
    a fish costume. Was one of the prisoners impersonating someone?
    '), nl, !.

inspect(cabinet) :-
    write('
    The fancy cabinet is filled with your strawberry flavoured bait. You''re happy knowing it''s a hit among the fish.
    '), nl, !.

inspect(tables) :-
    write('
    The tables haven''t been used it a while. It looks like whoever was here left suddenly.
    '), nl, !.

inspect(shelves) :-
    write('
    Multiple cooking utensils lie on the shelves. You notice the old spoon you lost at the lake a few years ago.
    '), nl, !.

inspect(toolbox) :-
    write('
    Inside you find multiple knives, hammers, ropes and other tools. This might be useful later.
    '), nl, !.

/* Room descriptions*/
describe(home) :-
    write('
    Your cosy home. It''s warm inside, you wish you could stay here longer, but you need to get going soon.
    Outside you see the sun rising over the lake.
    '), nl.

describe(lake) :-
    write('
    The lake is peaceful at this hour. You hear a faint sound of the waves crashing and birds chirping.
    and the water is crystal clear.
    '), nl.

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
    It explains why it''s out of use and open.
    There is a human '),
    ansi_format([fg(magenta)], 'skeleton', []),
    write(' near the wall, something''s sticking out of it''s stomach.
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
    You see a mechanic vendor at the end of an alley he might have what you''ve been looking for.
    '), nl.

describe(junkyard) :-
    write('
    With a ginormous pile of rubbish,
    you can see something''s shining on the very far tip of this mountain.
    '), nl.

describe(elevator) :-
    write('
    elevators description
    '), nl.

describe(outskirts) :-
    write('
    outskirts description
    '), nl.

describe(elevator_room) :-
    write('
    Elevator rooms description
    '), nl.

describe(kings_chambers) :-
    write('
    Kings chambers description
    '), nl.
