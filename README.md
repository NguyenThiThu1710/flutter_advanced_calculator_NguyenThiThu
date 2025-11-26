# Advanced Calculator – Flutter Project
Author: Nguyễn Thị Thu  
Student ID: 2224801030175

## Overview
Advanced Calculator là ứng dụng máy tính nâng cao viết bằng Flutter, hỗ trợ Basic, Scientific và Programmer mode.

## Features
### Basic Mode
- Cộng, trừ, nhân, chia
- Phần trăm, CE, C, ±

### Scientific Mode
- sin, cos, tan, asin, acos, atan  
- ln, log, log2  
- x², x³, xʸ, √, ∛  
- Dấu ngoặc, hằng số π  
- 2nd mode

### Programmer Mode
- BIN / OCT / DEC / HEX  
- AND, OR, XOR, NOT  
- Shift << >>  
- Hex A–F

### History
- Vuốt lên mở History
- Nhấn giữ C để xóa toàn bộ

### Settings
- Theme: Light / Dark / System  
- Decimal precision 2–10  
- Degrees / Radians  
- Haptic ON/OFF  
- Sound effects ON/OFF

### Gestures
- Swipe right: xóa 1 ký tự
- Pinch: đổi font size
- Swipe up: mở lịch sử

### Animations
- Shake khi lỗi  
- Button scale  
- Fade-in kết quả

## Architecture
lib/
├── models  
├── providers  
├── screens  
├── widgets  
├── utils  
└── services

## How to Run
flutter pub get  
flutter run

## Testing
flutter test

