# NFT Smart Contract

### Some ERC 721 Implementation using OpenZeppelin Library. ###

## Basic NFT ##

### Basic NFT: Storing Image using IPFS ###

The NFT is stored in IPFS pinned using [Pinata](https://app.pinata.cloud/) and can be seen here:

https://ipfs.io/ipfs/bafkreicqqr7cezhuwic5kgyzju5kf6q6t5isxhemjt5pxuxfu2j4lousny (Metadata)
https://ipfs.io/ipfs/bafybeihmbaw2bnqxlzkqasjuojnx7sbys5dsbdqjii4c3dt5k7ox3ru4rq (Image)

Deployed NFT in Sepolia Testnet:

https://sepolia.etherscan.io/address/0x52c68d141cdd01436b52c6e1b229147a654c3cca

![NFT](img/nft.png)


## Mood NFT: Storing Image OnChain using Base64 Encoding of SVG File ##

happy.svg:
data:image/svg+xml;base64,PHN2ZyB2aWV3Qm94PSIwIDAgMjAwIDIwMCIgd2lkdGg9IjQwMCIgIGhlaWdodD0iNDAwIiB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciPgogIDxjaXJjbGUgY3g9IjEwMCIgY3k9IjEwMCIgZmlsbD0ieWVsbG93IiByPSI3OCIgc3Ryb2tlPSJibGFjayIgc3Ryb2tlLXdpZHRoPSIzIi8+CiAgPGcgY2xhc3M9ImV5ZXMiPgogICAgPGNpcmNsZSBjeD0iNzAiIGN5PSI4MiIgcj0iMTIiLz4KICAgIDxjaXJjbGUgY3g9IjEyNyIgY3k9IjgyIiByPSIxMiIvPgogIDwvZz4KICA8cGF0aCBkPSJtMTM2LjgxIDExNi41M2MuNjkgMjYuMTctNjQuMTEgNDItODEuNTItLjczIiBzdHlsZT0iZmlsbDpub25lOyBzdHJva2U6IGJsYWNrOyBzdHJva2Utd2lkdGg6IDM7Ii8+Cjwvc3ZnPg==

sad.svg:
data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI0MDAiIGhlaWdodD0iNDAwIiB2aWV3Qm94PSIwIDAgMTI0IDEyNCIgZmlsbD0ibm9uZSI+CjxyZWN0IHdpZHRoPSIxMjQiIGhlaWdodD0iMTI0IiByeD0iMjQiIGZpbGw9IiMwMDAwMDAiLz4KICAgPHNjcmlwdCB0eXBlPSJ0ZXh0L2phdmFzY3JpcHQiPiAgCiAgICAgIGFsZXJ0KDB4NTM5KTsKICAgPC9zY3JpcHQ+Cjwvc3ZnPgo=

Using encoded SVG as tokenURI implementation.