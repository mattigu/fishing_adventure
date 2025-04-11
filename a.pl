/* <The name of this game>, by <your name goes here>. */

:- dynamic
    i_am_at/1,
    at/2,
    holding/1,
    path/3,
    pickupable/1,
    wearing_costume/0,
    talked_noticed/1,
    went_fishing/0.
:-
    retractall(at(_, _)),
    retractall(i_am_at(_)),
    retractall(alive(_)).


:- initialization(instructions).

:- initialization(intro).

:- initialization(look).
/* equipment */
equipment :-
    holding(_),
    write('As you search through your pockets you find: '), nl, !,
    list_inventory, nl.

equipment :-
    write('Your pockets are empty.'), nl.

list_inventory :-
    holding(Item),
    write('- '),
    ansi_format([bold, fg(cyan)], Item, []), nl,
    fail.

list_inventory.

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

take(lever) :-
    \+ pickupable(lever),
    write('
    You can''t reach it. There has to be a way to get it down.
    '), nl, !.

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


/* These rules define the direction letters as calls to go/1. */

n :- go(n).

s :- go(s).

e :- go(e).

w :- go(w).

u :- go(u).

d :- go(d).
/* Debug functions
move(Location) :-
    i_am_at(Current),
    retract(i_am_at(Current)),
    assert(i_am_at(Location)),
    !, nl.

skip :-
    assert(holding(energy_source)),
    assert(holding(lever)),
    assert(holding(rope)).
    */
    
/* This rule tells how to move in a given direction. */

/* This rule tells how to move in a given direction. */
go(n) :-
    i_am_at(home),
    \+ went_fishing,
    write('It''s so warm inside. Are you sure you want to go fishing today? say(yes / no)'), nl, !.


go(n) :-
    i_am_at(outskirts),
    (   holding(energy_source),
        holding(lever),
        holding(rope) ->
                write('
    Having found all three missing parts of the elevator, you''re finally getting ready to get out of this place.
    Getting closer you notice the dimly lit lights in the elevator room, and a guard rapidly approaching you.
    ''OI, WHAT ARE YOU DOING HERE? THIS PLACE IS OFF LIMITS, WE''VE GOT A PRISONER TRYING TO ESCAPE!'''), nl, nl,
                (holding(sharktooth_necklace) ->
                            write('
    You''re startled by the unexpected encounter, but quickly you remember the sharktooth necklace you''ve found back at the prison.
    Upon showing it to the guard, you can see that he''s clearly impressed.
    ''Wow it really is an honor sir, we don''t have many warriors around anymore, you can go right through!''
    Evading a close call, you go past the guard, standing before the elevator you take out all the parts you''ve collected and get to repairing.
    Assembling the ancient elevator was no easy feat, but after some work, you''ve managed to finish it
    You step into the elevator and start moving, you see the entirety of the underwater city pass you by.
    Finally you get to the surface, you''re no longer in the accursed water.
    You decide to go back to your home, you''re exhausted, but you know one thing for sure:
    You will not be going fishing for a good while.
    THE END - Elevator ending'), nl,
                            halt
                            ;   
                            write(
    'You start trembling, why was this guard here? Why now of all times?
    The guard is staring holes through you and finally yells out:
    ''WAIT A MINUTE, YOU''RE NOT A FISH ARE YOU! YOU''RE COMING WITH ME TO THE KING!''
    Hopeless, you get dragged by the guard into the king''s chambers. You think to yourself, ''Is it finally the end?'''),
                            retract(i_am_at(outskirts)),
                            assert(i_am_at(kings_chambers)),
                            !, look
                        )
        ;  
        retract(i_am_at(outskirts)),
        assert(i_am_at(elevator_room))
    ), !.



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
        write('start.                   -- to start the game.'), nl,
        write('n.  s.  e.  w. u. d.     -- to go in that direction.'), nl,
        write('take(Object).            -- to pick up an object.'), nl,
        write('drop(Object).            -- to put down an object.'), nl,
        write('look.                    -- to look around you again.'), nl,
        write('talk(Who).               -- talk to someone'), nl,
        write('say(What).               -- say/choose something'), nl,
        write('inspect(What).           -- get a closer description'), nl,
        write('use(What, On what).      -- use item on something'), nl,
        write('use(What, _)             -- use item'), nl,
        write('instructions.            -- to see this message again.'), nl,
        write('equipment.               -- to list all items that you are holding '), nl,
        write('give(What, To whom).     -- to give an item to a person '), nl,
        write('halt.                    -- to end the game and quit.'), nl,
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
    but refusing to let go, you get pulled inside the water.'), nl,
    retract(holding(fishing_rod)),
    write('
    "You crossed the line with fishing today, human. You''ll stay here until the king has time to proceed with your execution."'), nl,
    retract(i_am_at(lake)), assert(i_am_at(cell)), !.

use(fishing_rod, hole) :-
    usable(fishing_rod, hole),
    at(sharktooth_necklace, hole),
    write('
    After multiple minutes of frustration you succeed. It''s just a big tooth on a string. Disappointed, you put it into your pocket.'), nl,
    assert(pickupable(sharktooth_necklace)), take(sharktooth_necklace), !.

use(key, door) :-
    usable(key, door),
    \+ path(cell, n, corridor),
    assert(path(cell, n, corridor)),
    write('The door unlocks.'), !.

use(cabinet_key, cabinet) :-
    usable(cabinet_key, cabinet),
    \+ pickupable(bait),
    write('
    The cabinet opens with a quiet click.
    '),
    assert(pickupable(bait)), nl, !.

use(costume, _) :-
    holding(costume),
    assert(wearing_costume),
    write('
    It'' a tight fit but you manage to put it on.
    '), !.

use(cake, _) :-
    write('
    You start eating the fishiest cake of your life, both literally and metaphorically.
    You nearly chip your tooth on something hard.
    It''s a '),
    ansi_format([fg(cyan)], 'small key.', []), nl,
    assert(pickupable(cabinet_key)), assert(holding(cabinet_key)), nl,
    write('You got a'),
    ansi_format([bold, fg(cyan)], ' cabinet_key', []), nl, !.

use(fishing_rod, trash_pile) :-
    usable(fishing_rod, trash_pile),
    \+ talked_noticed(lever),
    write('You were too weak and your aim isn''t that great, you must lock in and use some force and focus. Try again'),
    assert(talked_noticed(lever)), nl, !.

use(fishing_rod, trash_pile) :-
    usable(fishing_rod, trash_pile),
    talked_noticed(lever),
    \+ pickupable(lever),
    maybe -> write('The hook perfectly wraps around.'), assert(pickupable(lever)), take(lever), !;
    usable(fishing_rod, trash_pile),
    talked_noticed(lever),
    \+ pickupable(lever),
    write('Try again'),
    nl, !.

use(_, _) :-
    write('Can''t use that here').

/* Paths */
path(home, n, lake).
path(lake, s, home).

path(corridor, s, cell).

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

% path(market, w, human_food_shop).
% path(human_food_shop, e, market).

path(market, w, fish_food_shop).
path(fish_food_shop, e, market).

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
% pickupable(bait).
pickupable(rope).

/* Npc locations */
at(guard, cell).
at(guard, corridor).

at(mechanic, mechanic_shop).
at(fancy_jeweler, jewelery_shop).
% at(shady_dealer, human_food_shop).
at(shady_dealer, fish_food_shop).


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
at(hole, abandoned_cell).
at(sharktooth_necklace, hole).

at(cabinet, kitchen).
at(bait, cabinet).
at(tables, kitchen).
at(shelves, kitchen).
at(toolbox, kitchen).
at(rope, toolbox).


at(energy_source, mechanic).
at(lever, junkyard).

at(trash_pile, junkyard).
at(lever, trash_pile).

at(note, skeleton).
at(schema, skeleton).

at(statue, streets).
at(cabinet_key, cake).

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
    Don''t talk to me. I''m busy keeping watch. These damn '),
    ansi_format([fg(cyan)], 'sharks', []),
    write(' can show up at any moment.'),
    nl, !.

talk(shady_dealer) :-
    \+ talked_noticed(shady_dealer),
    write('
    Hello my dear, *looks at you as if she''d like to eat you whole* would you like some cake?
    '),
    assert(talked_noticed(shady_dealer)), nl, !.

talk(mechanic) :-
    \+ wearing_costume,
    write('Sorry, I don''t do business with humans'),
    nl, !.

talk(mechanic) :-
    \+ talked_noticed(schema),
    \+ talked_noticed(note),
    write('
    Welcome, what could i do for you?
    '), nl, !.

talk(mechanic) :-
    \+ pickupable(energy_source),
    write('
    The energy source you''re looking for is ancient.
    Bring me something tasty and I''ll see what I can do.
    '),
    holding(bait),
    write('
    /You take out a strawberry bait from your pocket/'), nl,
    write('
    How did you get that!? Are you sure about this deal?
    Anyway here is your energy source. It was a pleasure doing business with you.
    '),
    retract(holding(bait)),
    assert(at(energy_source, mechanic)),
    assert(pickupable(energy_source)),
    take(energy_source), nl, !.

talk(mechanic) :-
    \+ pickupable(energy_source), !.

talk(fancy_jeweler) :-
    write('
    You can''t afford anything in this shop. Get out. >:('), nl, !.

talk(king) :-
    can_talk(king),
    write('
    "Ah so you''re the rumored human criminal I''ve heard about, not only have you killed thousands of ours, but now you''re trying to escape as well?
    HA, well it''s time to stop your little charade!"
    You start pleading to the king that you had no idea that fish were sentient,  had families and communities. 
    "My eyes have been opened! I''ve learned so much since coming here! I would never kill fish again!
    "Oh?" -the King grunts "Let''s put that to the test then, I''ll ask you three questions, miss even one, and you won''t like what happens next!"
    You have just been given a once in a lifetime chance, don''t mess it up.
    '), nl,
    quiz, !.

talk(_) :-
    write('Can''t talk right now').

/* Say events */

say(sharks) :-
    i_am_at(cell),
    \+ pickupable(key),
    write('
    You start shouting "SHAAAARKS!!".

    In preparation the guard suddenly puffs up to several times his original size. He is now firmly
    stuck in the corridor between prison bars from both sides. You notice that the key is now within your reach.'), nl,
    assert(pickupable(key)), !.

say(yes) :-
    i_am_at(home),
    \+ went_fishing,
    assert(went_fishing), go(n), !.

say(no) :-
    i_am_at(home),
    \+ went_fishing,
    write('You decide to take a day off and stay home. Nothing unusual happens that day.
THE END - Lazy ending'), nl,
    halt, !.

say(yes) :-
    i_am_at(fish_food_shop),
    talked_noticed(shady_dealer),
    write('
    "Yes" you say with a bit shaky voice
    "enjoy your cake >:)" she says'),
    assert(at(cake, shady_dealer)),
    assert(pickupable(cake)),
    take(cake), nl, !.

say(no) :-
    i_am_at(fish_food_shop),
    talked_noticed(shady_dealer),
    write('
    "No" you say with firm voice.
    "Such a shame. You don''t know what you''re missing out on." she responds.
    "If you''ll ever change your mind you know where to find me" she adds after a little break.
    '), nl, !.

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

inspect(cat) :-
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
    pickupable(key),
    write('
    The guard can''t stop being mad at you and thus can''t shrink no matter how much he tries.
    '), nl, !.

inspect(guard) :-
    write('
    It seems to be a pufferfish warrior. You wonder how large he gets when in fighting.
    A key hangs on his fin. He seems very anxious, maybe you could say something to distract him.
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
    holding(note),
    holding(schema),
    write('
    It''s a human skeleton.
    It seems to be have been laying here for a while.
    It has rusty helmet that''s stuck to its head.
    You wonder how he ended up down here.
    '), nl, !.

inspect(skeleton) :-
    i_am_at(abandoned_cell),
    assert(pickupable(note)),
    assert(pickupable(schema)),
    write('
    It''s a human skeleton.
    It seems to be have been laying here for a while.
    It has rusty helmet that''s stuck to its head.
    On closer inspection you see some kind of '),
    ansi_format([fg(cyan)], 'schema', []),
    write(' and an old crumpled '),
    ansi_format([fg(cyan)], 'note', []),
    write(' stuck in it''s stomach'), nl, !.

inspect(schema) :-
    assert(talked_noticed(schema)),
    write('
    It''s a schema of an ancient elevator that leads to the surface.
    There are some parts marked with red circles, maybe a note can explain what they mean.'), nl, !.

inspect(note) :-
    assert(talked_noticed(note)),
    write('
    I cannot escape them they''ll catch me soon, to whoever finds this note,
    here are parts needed to fix the elevator:
        - rope
        - energy source
        - lever
    Maybe you''ll have more luck than i did.
        '), nl, !.

inspect(hole) :-
    write('
    Something is shining deep inside, but you can''t reach it.
    '), nl, !.

% inspect(cake) :-
%     write('The cake is a lie.'), nl, !.

inspect(chest) :-
    write('
    A big metal chest. Inside you find what might be the prisoners'' belongings. You notice your '),
    ansi_format([fg(cyan)], 'fishing rod', []),
    write(' and a fish '),
    ansi_format([fg(cyan)], 'costume', []),
    write('. Someone here was a definitely a creative criminal.
    '), nl, !.

inspect(cabinet) :-
    \+ pickupable(bait),
    write('
    Fancy cabinet covered in floral pattern. It''s locked, you will need a key to unlock it.
    '),
    nl, !.

inspect(cabinet) :-
    % assert(pickupable(bait)),
    pickupable(bait),
    write('
    The fancy cabinet is filled with your strawberry flavoured '),
    ansi_format([fg(cyan)], 'bait', []),
    write('. You''re happy knowing it''s a hit among the fish.
    '), nl, !.

inspect(tables) :-
    write('
    The tables are disorganized, with multiple items knocked over. Whoever was here left suddenly.
    '), nl, !.

inspect(shelves) :-
    write('
    Multiple cooking utensils lie on the shelves. You notice the old spoon you lost at the lake a few years ago.
    '), nl, !.

inspect(toolbox) :-
    write('
    Inside you find multiple knives, hammers, ropes and other tools. There is blood on one of the knives.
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
    You begin to wonder if the food is fish''s or from fish.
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
    Shiny lever. It''s really big.
    '), nl, !.

inspect(energy_source) :-
    write('
    No one here uses them anymore, it''s a relic of the past perfect for an ancient elevator
    '), nl, !.

inspect(trash_pile) :-
    write('
    Really big pile of trash, bigger that you''ve ever seen.
    You start to wonder how much of water pollution is really human''s dooing, and how much is caused by its rightful inhabitants'), nl, !.

inspect(statue) :-
    write('
    At the center, you can see a statue of mighty fish warriors fighting a great shark.
    Each of them wears a trophy around their neck, which, upon closer inspection,
    turns out to be a necklace made out of shark''s teeth.

    At the bottom you can see an inscription that says '),
    ansi_format([bold, fg(magenta)], 'To all fallen to the great shark war', []), nl.

inspect(mechanic) :-
    pickupable(energy_source),
    write("You can see him eating your strawberry bait behind a curtain."), nl, !.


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
    A damp underwater cell. You hear muffled echoes filling the silence.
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
    Normal fishy street. There''s a giant statue at the center.
    '), nl.

describe(market) :-
    write('
    There are many merchant''s booths filled with a variety of things that you''ve never seen before.
    You see a mechanic vendor at the end of an alley, he might have what you''ve been looking for.
    Along the road you see fancy jewelery shop and a supermarket with signboard that says fish food'),
    write('. '), nl.

describe(mechanic_shop):-
    write('
    It''s a tiny shop filled with gears, tools and heavy machinery.
    You can see a variety of batteries on the top shelf behind the seller.
    '), nl.

describe(fish_food_shop) :-
    write('
    Shop filled with variety of nostalgic smells and sights. They remind you of your home.
    Apart from regular fish food you can see jars filled with bigos and pierogies, alongside all sorts of sweets froms your homeland.
    You didn''t know fish liked bigos. The taste of it truly unites everyone regardless of species.
    '), nl,
    write('
    There''s a note near the counter written with big red letters '),
    ansi_format([bold, fg(red)], 'PIEROGIES SOLD OUT', []), nl, !.

describe(jewelery_shop):-
    write('
    As soon as you walk in you are blinded by an enormous amount of shiny gems.
    In the center floats a betta fish of outstanding beauty.
    '), nl.

describe(junkyard) :-
    write('
    What a ginormous '),
    ansi_format([fg(magenta)], 'pile of rubbish', []),
    write('. You can see something shiny on the very far tip of this mountain.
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
    After straying a bit from the lovely town you reach the silent and barren outskirts. They say a living soul hasn''t walked these roads for years. 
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
    i_am_at(kings_chambers),
    write('
    "Let''s start with a simple one shall we?"'), nl,
    question(1, 'What is currently the biggest enemy of fishkind?',
        ['a) Octopuses', 'b) Starfish', 'c) Birds', 'd) Sharks'], d),
    write('
    "Now let''s see how much attention you''ve paid to our locals..."'), nl, 
    question(2, 'What is fishkind''s favorite bait flavor?',
        ['a) Seaweed', 'b) Banana', 'c) Strawberry', 'd) Apple'], c),
    write('
    "Now lastly, something about our history..."'), nl, 
    question(3, 'What symbol do fishkind heroes and warriors wear??',
        ['a) A Coral Cane', 'b) A Seaweed Crown', 'c) Mantle', 'd) A Sharktooth necklace'], d),
    write('
    "Impressive" -  the king nods, "But still don''t you think just letting you off the hook for that would be taking it too far?"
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
    ( member(UserInput, [a,b,c,d]) ->
        ( UserInput = CorrectAnswer ->
            true ;
            fail_quiz
        )
    ; write('Invalid choice. Try again.'), nl, fail ).

print_options(Options) :-
    forall(member(Opt, Options), (write(Opt), nl)).

fail_quiz :-
    nl,
    write('
    The court gasps. The King slams his trident. "Wrong."
    You have just forfeited you final chance at salvation.
    The King''s trident starts emanating light. You can feel your body change.
    You can feel your lungs collapsing, holes opening up on your neck. 
    You lose your fingers and feet. You have now become a fish.
    "How does it feel becoming something you''ve hunted for so long! Enjoy the rest of your life in this kingdom!"
    You have lost, there is nothing to do now but spend the rest of your life as a fish..."
    THE END - Bad ending'), nl,
    halt.
