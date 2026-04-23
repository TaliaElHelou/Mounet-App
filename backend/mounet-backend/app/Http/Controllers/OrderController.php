<?php

namespace App\Http\Controllers;

use App\Models\Order;
use App\Models\Listing;
use App\Models\Notification;
use Illuminate\Http\Request;

class OrderController extends Controller
{
    public function received(Request $request)
    {
        $orders = Order::with(['buyer', 'listing'])
            ->where('seller_id', $request->user()->id)
            ->orderBy('created_at', 'desc')
            ->get();

        return response()->json($orders);
    }

    public function placed(Request $request)
    {
        $orders = Order::with(['seller', 'listing'])
            ->where('buyer_id', $request->user()->id)
            ->orderBy('created_at', 'desc')
            ->get();

        return response()->json($orders);
    }

    public function store(Request $request)
    {
        $request->validate([
            'listing_id' => 'required|exists:listings,id',
            'delivery_method' => 'required|in:Delivery,Pickup',
            'delivery_address' => 'nullable|string',
            'quantity' => 'nullable|integer|min:1',
        ]);

        $listing = Listing::findOrFail($request->listing_id);
        
        // Get quantity to order (default to 1)
        $orderQuantity = $request->quantity ?? 1;
        
        // Check if enough quantity available
        if ($listing->quantity < $orderQuantity) {
            return response()->json([
                'message' => 'Not enough quantity available',
                'available' => $listing->quantity,
                'requested' => $orderQuantity,
            ], 400);
        }

        // Decrease the listing quantity
        $listing->quantity -= $orderQuantity;
        $listing->save();

        // Calculate total price
        $totalPrice = $listing->price * $orderQuantity;

        $order = Order::create([
            'buyer_id' => $request->user()->id,
            'seller_id' => $listing->user_id,
            'listing_id' => $listing->id,
            'total_price' => $totalPrice,
            'delivery_method' => $request->delivery_method,
            'items' => $listing->title . ' (x' . $orderQuantity . ')',
            'delivery_address' => $request->delivery_address,
            'status' => 'pending',
        ]);

        // Create notification for seller
        Notification::create([
            'user_id' => $listing->user_id,
            'title' => 'New Order Received',
            'message' => 'You have received a new order for ' . $listing->title . ' (x' . $orderQuantity . ')',
            'type' => 'order',
        ]);

        return response()->json([
            'message' => 'Order created successfully',
            'order' => $order->load(['buyer', 'seller', 'listing']),
            'new_quantity' => $listing->quantity,
        ], 201);
    }

    public function update(Request $request, $id)
    {
        $order = Order::findOrFail($id);

        // Check authorization
        if ($order->seller_id !== $request->user()->id && $order->buyer_id !== $request->user()->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $request->validate([
            'status' => 'required|in:pending,confirmed,delivered,cancelled',
        ]);

        $order->update(['status' => $request->status]);

        // Notify the other party
        $notifyUserId = $order->seller_id === $request->user()->id 
            ? $order->buyer_id 
            : $order->seller_id;

        Notification::create([
            'user_id' => $notifyUserId,
            'title' => 'Order Status Updated',
            'message' => 'Order status changed to: ' . $request->status,
            'type' => 'order',
        ]);

        return response()->json([
            'message' => 'Order updated successfully',
            'order' => $order->load(['buyer', 'seller', 'listing']),
        ]);
    }
}