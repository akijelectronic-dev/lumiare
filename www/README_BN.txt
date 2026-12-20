# Lumière Camera — Vivid update

এই build-এ:
- Soft Vivid, Vivid এবং Vivid Pro কালার প্রিসেট যোগ করা হয়েছে।
- Vivid ডিফল্ট প্রিসেট হিসেবে নির্বাচিত।
- Low-end ডিভাইসে filtered preview প্রায় 24fps-এ সীমিত করা হয়েছে, যাতে GPU চাপ কমে।
- Low-end ডিভাইসে 4K ও 60fps অপশন সীমিত করা হয়েছে।
- Low-end ডিভাইসে cinematic glow/grain/sharpening কমানো হয়েছে।

গুরুত্বপূর্ণ:
- প্রকৃত resolution, FPS, colour depth এবং detail ফোনের ক্যামেরা/Android browser/Capacitor support-এর ওপর নির্ভর করে।
- Vivid filter saturation/contrast বাড়ায়; এটি সেন্সরের হারানো detail ফিরিয়ে আনতে পারে না।
- 4K option কেবল ডিভাইসের reported camera capability অনুযায়ী দেখানো হয়।
- Android build-এ camera permission এবং Capacitor plugin configuration আলাদাভাবে ঠিক থাকতে হবে।

ব্যবহার:
1. ZIP extract করো।
2. আগের `index.html`-এর backup রাখো।
3. নতুন `index.html` দিয়ে replace করো।
4. GitHub-এ upload করে আগের মতো build করো।
