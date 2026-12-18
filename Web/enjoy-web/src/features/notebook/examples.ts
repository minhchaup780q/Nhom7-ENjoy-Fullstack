// Short examples for the Starters vocabulary used in the course.
const examples = new Map<string, string>();
function group(pattern: string, words: string) {
  for (const word of words.split(', ')) examples.set(word, pattern.replace('{}', word));
}

group('I can see a {} at the zoo.', 'zebra, hippo, giraffe, bear, polar bear, crocodile, lizard, monkey, snake, tiger, lion');
group('Look at the {} on the farm!', 'duck, dog, chicken, cat, sheep, goat, horse, cow, donkey, mouse, rabbit');
group('The {} is in the garden.', 'spider, bee, bird, frog, flower, tree, pet');
group('We can see the {} from here.', 'animals, playground, garden, park, bus stop, beach, sea, sun, shop, zoo');
group('My toys are in the {}.', 'bedroom, living room, bathroom, kitchen, dining room, hall, house, classroom, cupboard, box, bag, boat');
group('I can {} after school.', 'cook, take a bath, eat, sleep, play, watch tv, draw, paint, play badminton, play hockey, play tennis, play the guitar, play the piano, ride a bike, swim, watch television, catch a ball, hit a ball, kick a ball, play baseball, play basketball, play football, ride a horse, ride a skateboard, run, throw a ball, fish, fly a kite, have fun, listen to music, take photos, dance, read, sing, jump, walk, write');
group('The cat is next to the {}.', 'armchair, bed, clock, lamp, mirror, painting, phone, radio, rug, sofa, board, bookcase, door, wall, window, desk, chair, computer, keyboard, car, bus, train, motorbike, lorry, plane, ship, helicopter');
group('I wear my {} to school.', 'boots, cap, dress, hat, jacket, jeans, shirt, shoes, shorts, skirt, trousers, t-shirt, socks, glasses');
group('Can you {} the window?', 'clean, close, open, look at, point to');
group('I have a new {}.', 'camera, ruler, rubber, pencil, crayon, book, pen, pencil case, balloon, board game, teddy, toy, kite, doll, robot, ball, bike');
group('We are playing {}.', 'at the beach, in a boat, in the sea, in the sun, on the sand');
group('There is a {} in the water.', 'jellyfish, shell');
group('There are {} books on my desk.', 'two, three, four, five, six, seven, eight, nine, ten');
group('My favourite bag is {}.', 'blue, green, pink, red, purple, yellow, orange, white, black, brown, grey, gray');
group('I love my {}.', 'family, mother, mum, father, dad, grandfather, grandpa, grandmother, grandma, sister, brother, friend, teacher, cousin');
group('Can you touch your {}?', 'head, nose, arm, ear, hand, foot, feet, hair, leg, eye, mouth, face, ears, eyes, arms, legs, hands, teeth');
group('The little monster looks {}.', 'funny, angry, beautiful, ugly, happy, sad, nice, big, small, old, young');
group('My sister likes {} for lunch.', 'fruit, grapes, juice, meatballs, beans, meat, cake, chocolate, bread, lemonade, water, salad, milk, rice, ice cream, cheese, soup');
group('I have a {} in my lunch box.', 'sausage, burger, banana, mango, pear, carrot, sandwich');
group('My pencil is very {}.', 'long, short');
group('I have {} red ball.', 'one');
group('I eat an {} every day.', 'apple');
group('Please {} me a pencil.', 'give');
group('Please {} your toys.', 'pick up');
group('Can you {} the book on the desk?', 'put');
group('Can you {} me your picture?', 'show');
group('I {} playing with my friends.', 'enjoy');
group('My {} are in my bag.', 'sunglasses');
group('We make a castle in the {}.', 'sand');
group('I draw on white {}.', 'paper');
group('My dog has a short {}.', 'tail');
group('A fish has a long {}.', 'body');
group('My ball is on the {}.', 'floor');
group('What is your {} game?', 'favourite');
group('This is my {} bike.', 'new');

export const wordKey = (word: string) => word.trim().replace(/\s+/g, ' ').toLowerCase();

export function exampleFor(word: string) {
  const key = wordKey(word);
  return examples.get(key)?.replace('watch tv', 'watch TV').replace('t-shirt', 'T-shirt')
    ?? (/^\d+$/.test(key) ? `My number is ${key}.` : '');
}
