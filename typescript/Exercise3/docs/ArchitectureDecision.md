# Architecture

## Issue

As a **player and developer**, I need a concept of a **Deck**, **Cards** and the ability to **Shuffle** them."

There are 3 main features:

1. View the Deck
2. View each Card in the Deck  
3. Shuffle to change the order of Cards

Based on the requirements, I have chosen the following tech stack:

## For development

- Typescript: type safety.
- React: build interactive UI with component base architecture.
- Vite: provides a fast development environment.
- XState: a finite state machine library that separates state logic from UI, making it easier to manage card game rules.
- Lodash: handle shuffle deck

## For testing

Vitest: no extra configuration needed for Babel or Jest transforms, making it the natural test runner for Vite projects
React Testing Library: tests UI components by querying and interacting with DOM nodes