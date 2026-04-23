<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\Product;
use App\Models\Listing;
use App\Models\Notification;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // Create users
        $admin = User::create([
            'name' => 'Admin User',
            'username' => 'admin',
            'email' => 'admin@mounet.com',
            'phone' => '+961 12 345 001',
            'password' => Hash::make('password'),
        ]);

        $seller = User::create([
            'name' => 'Seller User',
            'username' => 'seller',
            'email' => 'seller@mounet.com',
            'phone' => '+961 12 345 002',
            'password' => Hash::make('password'),
        ]);

        $buyer = User::create([
            'name' => 'Buyer User',
            'username' => 'buyer',
            'email' => 'buyer@mounet.com',
            'phone' => '+961 12 345 003',
            'password' => Hash::make('password'),
        ]);

        // Create products
        $products = [
            [
                'name' => 'Tomatoes',
                'description' => 'Fresh red tomatoes, perfect for salads and cooking',
                'season' => 'Summer',
                'storage_info' => 'Store at room temperature for best flavor. Refrigerate only if fully ripe.',
                'usage_info' => 'Perfect for salads, sauces, and Mediterranean dishes',
            ],
            [
                'name' => 'Oranges',
                'description' => 'Sweet and juicy citrus fruits',
                'season' => 'Winter',
                'storage_info' => 'Keep in a cool place or refrigerate for longer freshness',
                'usage_info' => 'Great for fresh juice, desserts, or eating fresh',
            ],
            [
                'name' => 'Strawberries',
                'description' => 'Sweet red berries',
                'season' => 'Spring',
                'storage_info' => 'Refrigerate unwashed in original container. Wash before eating.',
                'usage_info' => 'Delicious in desserts, smoothies, or eaten fresh',
            ],
            [
                'name' => 'Pumpkins',
                'description' => 'Large orange squash',
                'season' => 'Fall',
                'storage_info' => 'Store in a cool, dry place. Can last for months.',
                'usage_info' => 'Perfect for soups, pies, and roasting',
            ],
            [
                'name' => 'Apples',
                'description' => 'Crisp and sweet apples',
                'season' => 'Fall',
                'storage_info' => 'Refrigerate for best freshness. Can last several weeks.',
                'usage_info' => 'Great for snacking, baking, or making juice',
            ],
            [
                'name' => 'Cherries',
                'description' => 'Dark red sweet cherries',
                'season' => 'Summer',
                'storage_info' => 'Refrigerate unwashed. Best consumed within a week.',
                'usage_info' => 'Perfect for desserts, jams, or eating fresh',
            ],
            [
                'name' => 'Grapes',
                'description' => 'Sweet table grapes',
                'season' => 'Fall',
                'storage_info' => 'Refrigerate in perforated bag. Wash before eating.',
                'usage_info' => 'Great for snacking, fruit salads, or wine making',
            ],
            [
                'name' => 'Watermelon',
                'description' => 'Large juicy summer fruit',
                'season' => 'Summer',
                'storage_info' => 'Store whole at room temp. Refrigerate after cutting.',
                'usage_info' => 'Perfect for hot summer days, juices, and fruit salads',
            ],
        ];

        foreach ($products as $product) {
            Product::create($product);
        }

        // Create listings
        $listings = [
            [
                'user_id' => $seller->id,
                'title' => 'Fresh Organic Tomatoes',
                'description' => 'Locally grown organic tomatoes, just harvested',
                'price' => 5.99,
                'location' => 'Beirut',
                'delivery_method' => 'Delivery',
                'quantity' => 10,
            ],
            [
                'user_id' => $seller->id,
                'title' => 'Sweet Strawberries',
                'description' => 'Fresh strawberries from local farms',
                'price' => 8.50,
                'location' => 'Tripoli',
                'delivery_method' => 'Pickup',
                'quantity' => 5,
            ],
            [
                'user_id' => $admin->id,
                'title' => 'Homemade Olive Oil',
                'description' => 'Extra virgin olive oil from family groves',
                'price' => 15.00,
                'location' => 'Sidon',
                'delivery_method' => 'Delivery',
                'quantity' => 20,
            ],
            [
                'user_id' => $admin->id,
                'title' => 'Fresh Herbs Bundle',
                'description' => 'Mixed fresh herbs: mint, basil, parsley',
                'price' => 3.00,
                'location' => 'Byblos',
                'delivery_method' => 'Pickup',
                'quantity' => 15,
            ],
            [
                'user_id' => $seller->id,
                'title' => 'Organic Honey',
                'description' => 'Pure honey from mountain bees',
                'price' => 12.00,
                'location' => 'Zahle',
                'delivery_method' => 'Delivery',
                'quantity' => 8,
            ],
        ];

        foreach ($listings as $listing) {
            Listing::create($listing);
        }

        // Create notifications
        $notifications = [
            [
                'user_id' => $buyer->id,
                'title' => 'Welcome to Mounet!',
                'message' => 'Start browsing fresh local produce',
                'type' => 'system',
                'is_read' => false,
            ],
            [
                'user_id' => $buyer->id,
                'title' => 'New Season Alert',
                'message' => 'Summer produce is now available!',
                'type' => 'product',
                'is_read' => false,
            ],
            [
                'user_id' => $seller->id,
                'title' => 'Listing Approved',
                'message' => 'Your listing "Fresh Tomatoes" is now live',
                'type' => 'general',
                'is_read' => true,
            ],
            [
                'user_id' => $admin->id,
                'title' => 'New User Registered',
                'message' => 'A new user has joined Mounet',
                'type' => 'system',
                'is_read' => true,
            ],
        ];

        foreach ($notifications as $notification) {
            Notification::create($notification);
        }

        $this->command->info('Database seeded successfully!');
        $this->command->info('---');
        $this->command->info('Test Users Created:');
        $this->command->info('Admin: admin@mounet.com / password');
        $this->command->info('Seller: seller@mounet.com / password');
        $this->command->info('Buyer: buyer@mounet.com / password');
    }
}
