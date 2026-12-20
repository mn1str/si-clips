(deftemplate question
(slot name)
(multislot answers)
(slot type (allowed-values single multi))
)

(deftemplate response
(slot name)
(slot answer)
)

(deftemplate result
(slot name)
)

(deftemplate comment
(slot name)
)

(defrule ask-gender
=>
(assert (question (name gender) (answers male female) (type single)))
)

(defrule ask-male-relation
(response (name gender) (answer male))
=>
(assert (question (name male-relation) (answers dad brother uncle co-worker father-in-law) (type single)))
)

(defrule ask-last-gift
(response (name male-relation) (answer dad))
=>
(assert (question (name last-gift) (answers tie tools mug grill) (type single)))
)

(defrule ask-how-many-ties
(response (name last-gift) (answer tie))
=>
(assert (question (name how-many-ties) (answers over-75 between-30-75) (type single)))
)

(defrule ask-dads-handy
(response (name last-gift) (answer tools))
=>
(assert (question (name dads-handy) (answers yes no) (type single)))
)

(defrule ask-uses-mug
(response (name last-gift) (answer mug))
=>
(assert (question (name uses-mug) (answers yes no) (type single)))
)

(defrule ask-grill-excited
(response (name last-gift) (answer grill))
=>
(assert (question (name grill-excited) (answers yes no) (type single)))
)

(defrule ask-younger-or-older
(or
  (response (name male-relation) (answer brother))
  (response (name why-buying-her-gift) (answer sister))
)
=>
(assert (question (name younger-or-older) (answers younger older) (type single)))
)

(defrule ask-picked-on-him
(response (name male-relation) (answer brother))
(response (name younger-or-older) (answer younger))
=>
(assert (question (name picked-on-him) (answers yes no) (type single)))
)

(defrule ask-picked-on-you
(response (name male-relation) (answer brother))
(response (name younger-or-older) (answer older))
=>
(assert (question (name picked-on-you) (answers yes no) (type single)))
)

(defrule ask-last-time-saw-uncle
(response (name male-relation) (answer uncle))
=>
(assert (question (name last-time-saw-uncle) (answers last-xmas couple-weeks last-week) (type single)))
)

(defrule ask-is-your-boss
(response (name gender) (answer male))
(response (name male-relation) (answer co-worker))
=>
(assert (question (name is-your-boss) (answers yes no) (type single)))
)

(defrule ask-do-you-like-him
(response (name male-relation) (answer co-worker))
(response (name is-your-boss) (answer yes))
=>
(assert (question (name do-you-like-him) (answers yes no) (type single)))
)

(defrule ask-why-buying-her-gift
(response (name gender) (answer female))
=>
(assert (question (name why-buying-her-gift) (answers wife girlfriend mom mother-in-law sister co-worker) (type single)))
)

(defrule ask-considered-clothes
(response (name why-buying-her-gift) (answer wife))
(response (name brewers-fan) (answer no))
=>
(assert (question (name considered-clothes) (answers yes no) (type single)))
)

(defrule ask-do-you-know-her-size
(response (name why-buying-her-gift) (answer wife))
(response (name considered-clothes) (answer yes))
=>
(assert (question (name do-you-know-her-size) (answers yes no) (type single)))
)

(defrule ask-brewers-fan
(or
  (response (name why-buying-her-gift) (answer wife))
  (response (name why-buying-her-gift) (answer girlfriend))
)
=>
(assert (question (name brewers-fan) (answers yes no) (type single)))
)

(defrule ask-mom-brewers-fan
(response (name why-buying-her-gift) (answer mom))
=>
(assert (question (name mom-brewers-fan) (answers yes no) (type single)))
)

(defrule ask-what-else-she-like
(or
  (response (name mom-brewers-fan) (answer no))
  (response (name what-she-want) (answer no-answer))
)
=>
(assert (question (name what-else-she-like) (answers fun-day-night-out quality-time delicious-food-drink collecting-ornaments) (type single)))
)

(defrule ask-what-she-want
(response (name why-buying-her-gift) (answer mother-in-law))
=>
(assert (question (name what-she-want) (answers fruit-cake plaque sweater-for-dog poster no-answer) (type single)))
)

(defrule ask-spoiled-as-a-child
(response (name why-buying-her-gift) (answer sister))
(response (name younger-or-older) (answer younger))
=>
(assert (question (name spoiled-as-a-child) (answers yes no) (type single)))
)

(defrule ask-still-dwelling
(response (name why-buying-her-gift) (answer sister))
(response (name spoiled-as-a-child) (answer yes))
=>
(assert (question (name still-dwelling) (answers start-fresh) (type single)))
)

(defrule ask-do-you-know-anything-coworker
(response (name why-buying-her-gift) (answer co-worker))
=>
(assert (question (name do-you-know-anything) (answers yes no) (type single)))
)

(defrule ask-do-you-know-anything-sister
(response (name why-buying-her-gift) (answer sister))
(response (name spoiled-as-a-child) (answer no))
=>
(assert (question (name do-you-know-anything) (answers yes no) (type single)))
)

(defrule comment-fruit-cake
(response (name what-she-want) (answer fruit-cake))
=>
(assert (comment (name fruit-cake)))
)

(defrule comment-plaque
(response (name what-she-want) (answer plaque))
=>
(assert (comment (name plaque)))
)

(defrule comment-sweater-for-dog
(response (name what-she-want) (answer sweater-for-dog))
=>
(assert (comment (name sweater-for-dog)))
)

(defrule comment-poster
(response (name what-she-want) (answer poster))
=>
(assert (comment (name poster)))
)

(defrule comment-no-answer
(response (name what-she-want) (answer no-answer))
=>
(assert (comment (name no-answer)))
)

(defrule result-tie-over-75
(response (name how-many-ties) (answer over-75))
=>
(assert (result (name tie-over-75)))
)

(defrule result-tie-between-30-75
(response (name how-many-ties) (answer between-30-75))
=>
(assert (result (name tie-between-30-75)))
)

(defrule result-dads-handy-yes
(response (name dads-handy) (answer yes))
=>
(assert (result (name dads-handy-yes)))
)

(defrule result-dads-handy-no
(response (name dads-handy) (answer no))
=>
(assert (result (name dads-handy-no)))
)

(defrule result-uses-mug-yes
(response (name uses-mug) (answer yes))
=>
(assert (result (name uses-mug-yes)))
)

(defrule result-uses-mug-no
(response (name uses-mug) (answer no))
=>
(assert (result (name uses-mug-no)))
)

(defrule result-grill-fire-hazard
(or
  (response (name grill-excited) (answer yes))
  (response (name grill-excited) (answer no))
)
=>
(assert (result (name grill-fire-hazard)))
)

(defrule result-picked-on-him-yes
(response (name picked-on-him) (answer yes))
=>
(assert (result (name picked-on-him-yes)))
)

(defrule result-picked-on-him-no
(response (name picked-on-him) (answer no))
=>
(assert (result (name picked-on-him-no)))
)

(defrule result-picked-on-you-yes
(response (name picked-on-you) (answer yes))
=>
(assert (result (name picked-on-you-yes)))
)

(defrule result-picked-on-you-no
(response (name picked-on-you) (answer no))
=>
(assert (result (name picked-on-you-no)))
)

(defrule result-uncle-couch
(or
  (response (name last-time-saw-uncle) (answer last-xmas))
  (response (name last-time-saw-uncle) (answer couple-weeks))
  (response (name last-time-saw-uncle) (answer last-week))
)
=>
(assert (result (name uncle-couch)))
)

(defrule result-boss-no
(response (name is-your-boss) (answer no))
=>
(assert (result (name boss-no)))
)

(defrule result-boss-liked
(response (name do-you-like-him) (answer yes))
=>
(assert (result (name boss-liked)))
)

(defrule result-boss-disliked
(response (name do-you-like-him) (answer no))
=>
(assert (result (name boss-disliked)))
)

(defrule result-father-in-law
(response (name male-relation) (answer father-in-law))
=>
(assert (result (name father-in-law)))
)

(defrule result-wife-fan
(response (name why-buying-her-gift) (answer wife))
(response (name brewers-fan) (answer yes))
=>
(assert (result (name wife-fan)))
)

(defrule result-wife-no-clothes
(response (name considered-clothes) (answer no))
=>
(assert (result (name wife-no-clothes)))
)

(defrule result-wife-knows-size
(response (name do-you-know-her-size) (answer yes))
=>
(assert (result (name wife-knows-size)))
)

(defrule result-wife-doesnt-know-size
(response (name do-you-know-her-size) (answer no))
=>
(assert (result (name wife-doesnt-know-size)))
)

(defrule result-girlfriend-fan
(response (name why-buying-her-gift) (answer girlfriend))
(response (name brewers-fan) (answer yes))
=>
(assert (result (name girlfriend-fan)))
)

(defrule result-girlfriend-not-yet
(response (name why-buying-her-gift) (answer girlfriend))
(response (name brewers-fan) (answer no))
=>
(assert (result (name girlfriend-not-yet)))
)

(defrule result-mom-fan
(response (name mom-brewers-fan) (answer yes))
=>
(assert (result (name mom-fan)))
)

(defrule result-likes-general
(or
  (response (name what-else-she-like) (answer fun-day-night-out))
  (response (name what-else-she-like) (answer quality-time))
  (response (name what-else-she-like) (answer delicious-food-drink))
)
=>
(assert (result (name likes-general)))
)

(defrule result-likes-ornaments
(response (name what-else-she-like) (answer collecting-ornaments))
=>
(assert (result (name likes-ornaments)))
)

(defrule result-mother-in-law-forget-what-she-wants
(or
  (response (name what-she-want) (answer fruit-cake))
  (response (name what-she-want) (answer plaque))
  (response (name what-she-want) (answer sweater-for-dog))
  (response (name what-she-want) (answer poster))
)
=>
(assert (result (name mother-in-law-forget-what-she-wants)))
)

(defrule result-sister-older
(response (name why-buying-her-gift) (answer sister))
(response (name younger-or-older) (answer older))
=>
(assert (result (name sister-older)))
)

(defrule result-sister-start-fresh
(response (name still-dwelling) (answer start-fresh))
=>
(assert (result (name sister-start-fresh)))
)

(defrule result-cat-yes
(response (name do-you-know-anything) (answer yes))
=>
(assert (result (name cat-yes)))
)

(defrule result-cat-no
(response (name do-you-know-anything) (answer no))
=>
(assert (result (name cat-no)))
)
