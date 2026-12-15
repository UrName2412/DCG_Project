:- ensure_loaded(lexicon).
:- encoding(utf8).

% Câu có thể có trạng ngữ thời gian ở đầu. Cụm giới từ cuối câu
% có thể thuộc vị ngữ hoặc bổ nghĩa cho cả câu.
s(s(Subject, Predicate)) -->
    np(Subject),
    vp(Predicate).
s(s(Time, ',', Subject, Predicate)) -->
    time_prefix(Time),
    np(Subject),
    vp(Predicate).
s(s(Subject, Predicate, Place)) -->
    np(Subject),
    vp_core(Predicate),
    pp(Place).
s(s(Time, ',', Subject, Predicate, Place)) -->
    time_prefix(Time),
    np(Subject),
    vp_core(Predicate),
    pp(Place).

time_prefix(advp_time(Time)) -->
    word(time_adverb, Time),
    [','].

% Cụm danh từ.
np(np(pn(Name))) --> word(proper_name, Name).
np(np(pn(Pronoun))) --> word(pronoun, Pronoun).
np(np(n(Title), Person)) -->
    word(title_noun, Title),
    common_np(person_noun, Person).
np(Tree) --> common_np(person_noun, Tree).
np(Tree) --> common_np(object_noun, Tree).
np(Tree) --> common_np(place_noun, Tree).

common_np(Class, Tree) -->
    nominal(Class, Tree).
common_np(Class, np(det(Determiner), Nominal)) -->
    word(determiner, Determiner),
    nominal(Class, Nominal).
common_np(Class, np(det(cd(Number)), Nominal)) -->
    word(cardinal, Number),
    counted_nominal(Class, Nominal).

counted_nominal(person_noun, Tree) --> nominal(person_noun, Tree).
counted_nominal(place_noun, Tree) --> nominal(place_noun, Tree).
counted_nominal(object_noun, Tree) -->
    unit_np(Base),
    nominal_modifiers(Base, Tree).

nominal(Class, Tree) -->
    word(Class, Noun),
    nominal_modifiers(np(n(Noun)), Tree).
nominal(object_noun, Tree) -->
    unit_np(Base),
    nominal_modifiers(Base, Tree).

unit_np(np(un(Unit), n(Noun))) -->
    word(unit_noun, Unit),
    word(object_noun, Noun),
    { unit_for(Unit, Noun) }.

nominal_modifiers(Base, Tree) -->
    adjective_modifier(Base, Modified),
    demonstrative_modifier(Modified, Tree).

adjective_modifier(Base, Base) --> [].
adjective_modifier(np(n(Noun)), np(n(Noun), Adjective)) -->
    adjp(Adjective).
adjective_modifier(np(un(Unit), n(Noun)), np(np(un(Unit), n(Noun)), Adjective)) -->
    adjp(Adjective).

demonstrative_modifier(Base, Base) --> [].
demonstrative_modifier(Base, Tree) -->
    word(demonstrative, Demonstrative),
    { Base =.. [np|Children],
      append(Children, [dem(Demonstrative)], Parts),
      Tree =.. [np|Parts]
    }.

adjp(adjp(adj(Adjective))) -->
    word(adjective, Adjective).
adjp(adjp(adv(Degree), adj(Adjective))) -->
    word(degree_adverb, Degree),
    word(adjective, Adjective).

pp(pp(p(Preposition), Place)) -->
    word(preposition, Preposition),
    common_np(place_noun, Place).

% Giữ động từ, bổ ngữ và các thành phần bổ nghĩa cùng cấp trong cây vp.
vp(Tree) --> vp_core(Tree).
vp(Tree) -->
    vp_parts(Parts, [Place]),
    pp(Place),
    { Tree =.. [vp|Parts] }.

vp_core(Tree) -->
    vp_parts(Parts, []),
    { Tree =.. [vp|Parts] }.

vp_parts(Parts, Tail) -->
    verb_and_complement(Parts, Tail).
vp_parts([advp(adv(Aspect))|Parts], Tail) -->
    word(aspect_adverb, Aspect),
    verb_and_complement(Parts, Tail).
vp_parts([neg(Negation)|Parts], Tail) -->
    word(negation, Negation),
    verb_and_complement(Parts, Tail).
vp_parts([advp(adv(Degree)), v(Verb)|Parts], Tail) -->
    word(degree_adverb, Degree),
    word(vp_complement_verb, Verb),
    complement_after_degree(Verb, Parts, Tail).

verb_and_complement(Parts, Tail) -->
    simple_verb(Parts, Tail).
verb_and_complement([v(Verb), Complement|Tail], Tail) -->
    word(vp_complement_verb, Verb),
    vp_comp(Complement).

complement_after_degree(Verb, [Object|Tail], Tail) -->
    { entry(Verb, transitive) },
    np(Object).
complement_after_degree(_, [Complement|Tail], Tail) -->
    vp_comp(Complement).

vp_comp(Tree) -->
    simple_verb(Parts, []),
    { Tree =.. [vp|Parts] }.

simple_verb([v(Verb)|Tail], Tail) -->
    word(intransitive, Verb).
simple_verb([v(Verb), Object|Tail], Tail) -->
    word(transitive, Verb),
    np(Object).

word(Class, Token) -->
    [Token],
    { entry(Token, Class) }.
