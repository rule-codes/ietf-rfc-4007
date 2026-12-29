# ietf-rfc-4007

An independent implementation of IETF RFC 4007. Not affiliated with, endorsed by or certified by the IETF.

Use this package when an IPv6 address has to carry the zone it belongs to, such as fe80::1%eth0, and you need to read, write or check that text.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-4007", branch: "main")`
- `.product(name: "IETF RFC 4007", package: "ietf-rfc-4007")`
- `.product(name: "IETF RFC 4007 Foundation Integration", package: "ietf-rfc-4007")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 4007` (library)
- `IETF RFC 4007 Foundation Integration` (library)

## Traits

- `Coder`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_4007

- `IETF.RFC.4007` (enum)
- `IETF.RFC.4007.IPv6` (enum)
- `IETF.RFC.4007.IPv6.Address` (struct)
- `IETF.RFC.4007.IPv6.Address.Coder` (struct)
- `IETF.RFC.4007.IPv6.Address.Coder.Failure` (typealias)
- `IETF.RFC.4007.IPv6.Address.Coder.Output` (typealias)
- `IETF.RFC.4007.IPv6.Address.Error` (enum)
- `IETF.RFC.4007.IPv6.Address.Zone` (struct)
- `IETF.RFC.4007.IPv6.Address.Zone.Error` (enum)
