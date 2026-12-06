# Contributing to Uniform::HTMX

Bug reports, documentation fixes, tests, and code improvements are welcome.

## Report a problem

Use the [GitHub issue tracker](https://github.com/haxmeister/perl-Uniform-HTMX/issues).
Include your Perl version, module version, a small example, and the result
you expected. For security issues, follow [SECURITY.md](SECURITY.md) instead.

## Set up a development copy

Fork the repository on GitHub, clone your fork, and create a branch from
`main`. Then install the dependencies and run the tests:

```sh
cpanm --installdeps .
perl Makefile.PL
make
make test
```

For documentation checks, install Test::Pod 1.44 or newer. The POD test
skips when this optional module is not installed.

## Make a change

- Keep changes small and focused on the problem.
- Keep Uniform::HTMX independent of any web framework.
- Preserve the public API unless a breaking change has been discussed.
- Add tests that show the problem and verify the fix.
- Do not bypass header validation when adding response methods.
- Update the POD and README when behavior changes.

The tests in `t/01-methods.t` cover request and response methods.
The tests in `t/02-driver.t` cover the driver interface and extension hooks.

## Check the distribution

Run `make test` before submitting changes. When you add a file that
belongs in the CPAN archive, add it to `MANIFEST`. Build an archive with
`make dist` and check that it contains the required files.

## Submit your work

Push your branch to your fork and open a pull request against `main`.
Explain what changed, why it was needed, and which tests you ran.
Keep unrelated changes in separate pull requests.

The project uses the MIT License. See [LICENSE](LICENSE).
