# Security policy

## Supported versions

Please report security problems against the latest release of Uniform::HTMX
on CPAN. Older releases may also be affected, so include the version where
you first saw the problem. Fixes are intended for the current release line;
there is no promise of backports to every older version.

## Reporting a vulnerability

Send security reports privately to [HAX@cpan.org](mailto:HAX@cpan.org).
Please do not open a public GitHub issue for a problem that could expose
private data or allow an attacker to harm a running application.

Include as much of the following as you can:

- The Uniform::HTMX version and Perl version.
- The framework or driver you are using, if any.
- A small example that shows the problem.
- What you expected to happen and what happened instead.
- The possible impact on an application.

Remove passwords, tokens, session cookies, and other private data from your
example. Please give the maintainer a chance to investigate and prepare a
fix before sharing details publicly.

## Application safety

Uniform::HTMX checks outgoing header values for invalid references and
newline characters. Custom drivers should keep these checks in place.
Do not bypass the response validation helpers when adding new methods.

Your application is still responsible for checking permissions, validating
user input, and protecting private data. An htmx request header is not an
authentication or authorization check.

For ordinary bugs or feature requests, use the
[GitHub issue tracker](https://github.com/haxmeister/perl-Uniform-HTMX/issues).
