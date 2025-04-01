/* <The name of this game>, by <your name goes here>. */

:- dynamic i_am_at/1, at/2, holding/1, path/3.
:- retractall(at(_, _)), retractall(i_am_at(_)), retractall(alive(_)).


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
        notice_objects_at(Place),
        nl.


/* These rules set up a loop to mention all the objects
   in your vicinity. */

notice_objects_at(Place) :-
        at(X, Place),
        write('There is a '), write(X), write(' here.'), nl,
        fail.

notice_objects_at(_).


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
        write('n.  s.  e.  w.     -- to go in that direction.'), nl,
        write('take(Object).      -- to pick up an object.'), nl,
        write('drop(Object).      -- to put down an object.'), nl,
        write('look.              -- to look around you again.'), nl,
        write('talk(Who).         -- talk to someone'), nl,
        write('describe(What).    -- specific description'), nl,
        write('use(What, On what) -- use item on something'), nl,
        write('instructions.      -- to see this message again.'), nl,
        write('halt.              -- to end the game and quit.'), nl,
        nl.


/* This rule prints out instructions and tells where you are. */

start :-
        instructions,
        look.


/* These rules describe the various rooms.  Depending on
   circumstances, a room may have more than one description. */


/* Cell layout*/

use(key, door) :-
    usable(key, door),
    assert(path(cell, n, corridor)),
    assert(path(corridor, s, cell)), !.

use(_, _) :-
    write('Can''t use that here').


i_am_at(cell).

pickupable(key).
at(key, bed).
at(bed, cell).
at(door, cell).

at(guard, cell).

/*No idea how to do arithmetic rn for this interaction*/
talk(guard) :-
    can_talk(guard),
    write('Don''t talk to me'), !.

talk(_) :-
    write('Can''t talk right now').


describe(cell) :- write('
    You find yourself on the floor in a old damp prison cell underwater.
    Outside stands a human-like pufferfish. It seems to be the guard here.
    '), nl.

describe(bed) :- write('
    On the bed there lies a key.
    '), nl.

describe(corridor) :- write('The guard is firmly stuck in the narrow corridor. The prison extends further west'), nl.




