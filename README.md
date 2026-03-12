# Mimpi Chat-only v4 (Flutter)

এই ZIP এ **Auth UI + Home + Account + Chat (Firestore real-time)** রাখা আছে।

## 1) Firebase config বসাও (Mandatory)
Chat চালাতে Firebase লাগবে।

### Android
`android/app/google-services.json` ফাইলটা যোগ করো।

### iOS
`ios/Runner/GoogleService-Info.plist` ফাইলটা যোগ করো।

তারপর:
```bash
flutter clean
flutter pub get
flutter run
```

## 2) Firestore Collection Structure

**users/{uid}** (optional profile)

**conversations/{conversationId}**
- participants: [uid1, uid2]
- lastMessage: string
- updatedAt: serverTimestamp

**conversations/{conversationId}/messages/{messageId}**
- text: string
- senderId: uid
- createdAt: serverTimestamp
- seenBy: [uid]

## 3) Demo usage

App ওপেন করলে auto **anonymous sign-in** হবে।

`Chats` স্ক্রিনে গিয়ে **Peer UID** দিয়ে Start দিলে নতুন conversation খুলবে।

> টেস্ট করতে হলে ২টা ডিভাইস/এমুলেটর এ app চালিয়ে দুই পাশে UID copy করে cross-chat করতে পারবে।
