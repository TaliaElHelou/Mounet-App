<?php

namespace App\Http\Controllers;

use App\Models\Listing;
use Illuminate\Http\Request;

class ListingController extends Controller
{
    public function index(Request $request)
    {
        $query = Listing::with('user');

        // Search functionality
        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function($q) use ($search) {
                $q->where('title', 'like', "%{$search}%")
                  ->orWhere('description', 'like', "%{$search}%")
                  ->orWhere('location', 'like', "%{$search}%");
            });
        }

        // Filter by user
        if ($request->has('user_id')) {
            $query->where('user_id', $request->user_id);
        }

        $listings = $query->orderBy('created_at', 'desc')->get();

        return response()->json($listings);
    }

    public function show($id)
    {
        $listing = Listing::with('user')->findOrFail($id);
        return response()->json($listing);
    }

    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
            'price' => 'required|numeric|min:0',
            'location' => 'required|string|max:255',
            'delivery_method' => 'required|in:Delivery,Pickup',
            'quantity' => 'required|integer|min:1',
            'image_url' => 'nullable|string',
        ]);

        $listing = Listing::create([
            'user_id' => $request->user()->id,
            'title' => $request->title,
            'description' => $request->description,
            'price' => $request->price,
            'location' => $request->location,
            'delivery_method' => $request->delivery_method,
            'quantity' => $request->quantity,
            'image_url' => $request->image_url,
        ]);

        return response()->json([
            'message' => 'Listing created successfully',
            'listing' => $listing->load('user'),
        ], 201);
    }

    public function update(Request $request, $id)
    {
        $listing = Listing::findOrFail($id);

        // Check if user owns this listing
        if ($listing->user_id !== $request->user()->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $request->validate([
            'title' => 'sometimes|string|max:255',
            'description' => 'nullable|string',
            'price' => 'sometimes|numeric|min:0',
            'location' => 'sometimes|string|max:255',
            'delivery_method' => 'sometimes|in:Delivery,Pickup',
            'quantity' => 'sometimes|integer|min:1',
            'image_url' => 'nullable|string',
        ]);

        $listing->update($request->all());

        return response()->json([
            'message' => 'Listing updated successfully',
            'listing' => $listing->load('user'),
        ]);
    }

    public function destroy(Request $request, $id)
    {
        $listing = Listing::findOrFail($id);

        // Check if user owns this listing
        if ($listing->user_id !== $request->user()->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $listing->delete();

        return response()->json([
            'message' => 'Listing deleted successfully',
        ]);
    }
}
