<?php

namespace App\Http\Controllers;

use App\Models\Chat;
use App\Models\Message;
use Illuminate\Http\Request;

class ChatController extends Controller
{
    public function index(Request $request)
    {
        $userId = $request->user()->id;

        $chats = Chat::where('user1_id', $userId)
            ->orWhere('user2_id', $userId)
            ->with(['messages' => function($query) {
                $query->latest()->limit(1);
            }])
            ->get();

        return response()->json($chats);
    }

    public function show(Request $request, $id)
    {
        $chat = Chat::findOrFail($id);

        // Verify user is part of this chat
        if ($chat->user1_id !== $request->user()->id && $chat->user2_id !== $request->user()->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $messages = Message::where('chat_id', $id)
            ->with('sender')
            ->orderBy('created_at', 'asc')
            ->get();

        // Mark messages as read
        Message::where('chat_id', $id)
            ->where('sender_id', '!=', $request->user()->id)
            ->where('is_read', false)
            ->update(['is_read' => true]);

        return response()->json([
            'chat' => $chat,
            'messages' => $messages,
        ]);
    }

    public function sendMessage(Request $request, $id)
    {
        $chat = Chat::findOrFail($id);

        // Verify user is part of this chat
        if ($chat->user1_id !== $request->user()->id && $chat->user2_id !== $request->user()->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $request->validate([
            'content' => 'required|string',
        ]);

        $message = Message::create([
            'chat_id' => $id,
            'sender_id' => $request->user()->id,
            'content' => $request->content,
        ]);

        return response()->json([
            'message' => 'Message sent successfully',
            'data' => $message->load('sender'),
        ], 201);
    }
}
