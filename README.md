# Triplee - Advanced Android Mirroring System

A professional-grade Android mirroring and remote control system supporting both wireless (gRPC) and wired (USB) connections. Features include screen mirroring, touch input forwarding, file transfer, clipboard synchronization, audio streaming, and voice/video calling.

## Features

### Core Mirroring
- **Wireless Mirroring**: gRPC-based streaming with H.264/VP9 codec support
- **Wired Mirroring**: USB/ADB support for stable, high-speed connections
- **Touch Input Forwarding**: Full mouse/touch input support
- **Low Latency**: Optimized for responsive interaction

### Advanced Features
- **File Transfer**: Drag-and-drop file upload/download with progress tracking
- **Clipboard Synchronization**: Bidirectional clipboard sync between devices
- **Audio Streaming**: Device audio capture and desktop playback
- **Voice/Video Calling**: WebRTC-based peer-to-peer calling

### Cross-Platform
- **Android Client**: Kotlin-based server running on Android devices
- **Desktop Clients**: Electron app for Windows, macOS, and Linux
- **Web Support**: Optional web-based client for browser access

## Project Structure

```
triplee/
├── android/                 # Android app (Kotlin)
│   ├── app/
│   │   ├── src/
│   │   │   ├── main/
│   │   │   │   ├── AndroidManifest.xml
│   │   │   │   ├── kotlin/
│   │   │   │   └── res/
│   │   │   └── test/
│   │   └── build.gradle.kts
│   ├── gradle/
│   ├── settings.gradle.kts
│   └── build.gradle.kts
├── desktop/                 # Electron app (TypeScript)
│   ├── src/
│   │   ├── main/
│   │   ├── renderer/
│   │   └── preload/
│   ├── package.json
│   └── tsconfig.json
├── proto/                   # Protocol Buffers
│   ├── mirroring.proto
│   ├── call.proto
│   └── file.proto
├── docs/                    # Documentation
│   ├── architecture.md
│   ├── setup.md
│   └── api.md
└── README.md
```

## Quick Start

### Android Setup
```bash
cd android
# Build and run on device
./gradlew installDebug
```

### Desktop Setup
```bash
cd desktop
npm install
npm start
```

## System Architecture

### Communication Protocol
- **Wireless**: gRPC over TCP (port 12345)
- **Wired**: ADB forward with gRPC tunneling
- **Video Codec**: H.264/VP9 for efficient streaming
- **Voice/Video**: WebRTC for peer-to-peer communication

### Technology Stack
- **Android**: Kotlin, MediaProjection API, gRPC
- **Desktop**: Electron, TypeScript, React, WebGL
- **Protocol**: gRPC, Protocol Buffers, WebRTC
- **Video**: H.264/VP9 codec, hardware acceleration

## Development Phases

1. ✅ Project Setup & Structure
2. ⏳ Core Wireless Mirroring (Screen Capture + gRPC Streaming)
3. ⏳ Touch Input Forwarding
4. ⏳ USB/ADB Support
5. ⏳ File Transfer System
6. ⏳ Clipboard Synchronization
7. ⏳ Audio Streaming
8. ⏳ Voice/Video Calling
9. ⏳ Testing & Optimization
10. ⏳ Packaging & Distribution

## Requirements

### Android Requirements
- Android 5.0+ (API Level 21+) for basic functionality
- Android 6.0+ (API Level 23+) for full permission handling
- Device with screen capture support

### Desktop Requirements
- Windows 7+, macOS 10.13+, or modern Linux
- Node.js 14.0+
- Python 3.7+ (for build tools)

## Installation

### From Source
See [Setup Guide](docs/setup.md) for detailed installation instructions.

### Prebuilt Binaries
Coming soon in Releases section.

## Security

- All wireless connections use TLS/SSL encryption
- ADB connections authenticate through Android device
- No stored credentials on local machine
- Input validation on all protocols

## Documentation

- [Architecture Documentation](docs/architecture.md)
- [Setup & Installation](docs/setup.md)
- [API Reference](docs/api.md)
- [Troubleshooting](docs/troubleshooting.md)

## Contributing

Contributions are welcome! Please check the development guide for setup instructions.

## License

MIT License - See LICENSE file for details

## Status

🚀 **In Development** - Core features being implemented. Community feedback welcome!
