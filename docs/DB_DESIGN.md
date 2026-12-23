# Database Design

## Current status

Guayaba Decode has no database, database schema, tables, models backed by a database, or persistent relational relationships. Text transformation and file handling operate in memory; `assets/chars.json` is a bundled application asset, not a database.

There is therefore no database diagram or migration procedure to maintain.

## Change trigger

If text history, cloud synchronization, or another persistent data store is introduced, update this document before implementation with:

- storage technology and ownership of persisted data;
- every table or collection and its attributes;
- primary, foreign, and natural keys;
- relationships and cardinality;
- indexes, constraints, retention, and deletion behavior;
- migration and backup strategy;
- encryption and access-control requirements.

Related roadmap items are tracked in [TODO.md](TODO.md). Runtime data flow remains owned by [ARCHITECTURE.md](ARCHITECTURE.md).
