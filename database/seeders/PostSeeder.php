<?php

namespace Database\Seeders;

use App\Models\Post;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Http\File;
use Illuminate\Support\Facades\Storage;

class PostSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $users = User::all();

        // sample posts so the site has real looking content, some with an image
        $posts = [
            ['My first week learning Laravel', 'I started learning Laravel this week and I am surprised how much it does for you. Routes, controllers and Blade views all fit together nicely once you understand the folder structure.'],
            ['Weekend trip to Akaroa', 'We drove out to Akaroa on Saturday morning. The road over the hill has amazing views of the harbour and we stopped for fish and chips by the water before heading home.'],
            ['Best coffee spots in town', 'I have been trying a new cafe every week. So far my favourite is a small place near the river that does a great flat white and has plenty of seats by the window.', 'coffee.jpg'],
            ['Tips for taking better phone photos', 'Clean your lens, turn on the grid and try to shoot during golden hour. Tapping on the subject to set the focus also makes a big difference.'],
            ['Walking the Port Hills', 'The Port Hills track was busy today but the weather was perfect. It took about two hours return and you can see all the way to the mountains on a clear day.'],
            ['Homemade pizza night', 'We made pizza from scratch tonight. The dough needs about an hour to rise, so start early. Simple toppings like tomato, mozzarella and basil work best.', 'pizza.jpg'],
            ['Why I started a photo blog', 'I take a lot of photos on my phone and most of them never get seen again. Sharing a few each week here is a good way to look back on what I have been up to.'],
            ['Autumn colours in Hagley Park', 'The trees in Hagley Park are turning orange and red. It is one of the best times of the year to go for a walk or a bike ride through the park.', 'autumn-park.jpg'],
            ['Study tips for exam week', 'Break your study into short sessions with small breaks, keep your phone in another room and test yourself instead of just reading notes again.', 'study-books.jpg'],
            ['Sunrise at New Brighton', 'I got up early to watch the sunrise at New Brighton beach. It was cold but worth it, the sky turned pink and gold just before the sun came up.', 'beach-sunrise.jpg'],
            ['Trying out a new recipe', 'Tonight I cooked a simple butter chicken. It was easier than I expected and tasted much better than the takeaway version.'],
            ['A rainy day indoors', 'It rained all day so I stayed in, caught up on some reading and finally sorted out the photos on my laptop into folders.'],
            ['Road trip to Tekapo', 'Lake Tekapo is even bluer in real life. We stayed one night so we could see the stars, and the sky was full of them.', 'lake-stars.jpg'],
            ['Building my first website', 'My first website was just one page with a picture and a few links. Looking back it was very basic, but it is what got me interested in web development.', 'website.jpg'],
            ['Saturday market finds', 'The local market had fresh bread, strawberries and some handmade cards. It is a nice way to spend a Saturday morning and support small businesses.', 'market.jpg'],
            ['Learning to cook rice properly', 'Rinse the rice first, use the right amount of water and let it rest with the lid on for ten minutes after cooking. No more sticky rice.'],
            ['Cycling around the city', 'The new cycle lanes make it easy to get around the city by bike. I rode to class every day this week instead of taking the car.', 'bike.jpg'],
            ['Favourite places to study', 'The library is great when I need quiet, but sometimes a busy cafe helps me focus more. It depends on what kind of work I am doing.'],
            ['Snow on the mountains', 'There was fresh snow on the mountains this morning. You could see it clearly from the city and it looked beautiful against the blue sky.', 'snow-mountains.jpg'],
            ['Small goals for next month', 'Next month I want to read two books, walk at least three times a week and finish the photo gallery project I have been working on.'],
        ];

        foreach ($posts as $post) {
            $image = null;

            // copy the picture into storage if this post has one
            if (isset($post[2])) {
                $image = Storage::disk('public')->putFile('post_images', new File(database_path('seeders/images/' . $post[2])));
            }

            Post::factory()->create([
                'user_id' => $users->random()->id,
                'title' => $post[0],
                'body' => $post[1],
                'image' => $image,
            ]);
        }
    }
}
