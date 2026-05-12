# MediPulse AI - Architecture Documentation

## Overview
MediPulse AI is an offline-first, AI-enabled healthcare platform built with Flutter and Supabase.

## Tech Stack
- **Frontend**: Flutter 3.x
- **Backend**: Supabase (PostgreSQL, Auth, Storage, Realtime)
- **Notifications**: Firebase Cloud Messaging
- **Offline Storage**: Hive + SQLite
- **OCR**: Google ML Kit
- **Voice**: Speech-to-Text + Text-to-Speech
- **State Management**: Riverpod
- **Architecture**: Clean Architecture (Domain, Data, Presentation layers)

## Clean Architecture Layers

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│  (Screens, Widgets, ViewModels)         │
├─────────────────────────────────────────┤
│          Domain Layer                   │
│  (Use Cases, Entities, Repositories)    │
├─────────────────────────────────────────┤
│           Data Layer                    │
│  (Repositories, Data Sources, DTOs)     │
└─────────────────────────────────────────┘
```

## Core Principles
1. **Dependency Inversion**: High-level modules don't depend on low-level modules
2. **Single Responsibility**: Each class has one reason to change
3. **Open/Closed**: Open for extension, closed for modification
4. **Interface Segregation**: Clients shouldn't depend on unused interfaces
5. **Offline-First**: Core functionality works without internet
6. **Reactive**: Stream-based data flow with Riverpod
7. **Type Safety**: Strong typing throughout the codebase

## Module Structure
Each feature is a self-contained module with its own:
- Domain layer (entities, use cases, repository interfaces)
- Data layer (repository implementations, data sources, DTOs)
- Presentation layer (screens, widgets, state providers)

## State Management Strategy
- **Riverpod** for global state
- **Hive** for local persistence
- **Supabase Realtime** for live updates
- **Repository Pattern** for data access abstraction

## Offline Sync Strategy
1. All writes go to local Hive storage first
2. Background sync service attempts Supabase sync
3. Conflict resolution: Last-write-wins with timestamps
4. Sync status tracked per entity
5. Retry queue for failed operations

## Security
- JWT tokens stored securely
- Role-based access control (RBAC)
- Data encryption at rest (Hive encryption)
- HTTPS for all network calls
- Input validation and sanitization

## Accessibility
- Large touch targets (48px minimum)
- High contrast ratios (4.5:1 minimum)
- Screen reader support
- Voice-first interaction option
- Multilingual support (English, Hindi)
- Elderly-friendly UI patterns
