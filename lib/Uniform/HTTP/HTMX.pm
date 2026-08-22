package Uniform::HTMX;

use strict;
use warnings;
use Carp qw(croak);
use JSON::MaybeXS qw(encode_json);

our $VERSION = '1.00';

# Internal normalization utility available to all independent subclasses
sub _normalize_headers {
    my ($self, $hash) = @_;
    croak "Header argument must be a HASH reference" unless ref($hash) eq 'HASH';

    my %normalized;
    while (my ($key, $val) = each %$hash) {
        next unless defined $key;
        my $norm = lc $key;
        $norm =~ s/^http_//;
        $norm =~ s/_/-/g;
        $normalized{$norm} = $val;
    }
    return \%normalized;
}

# =========================================================================
# REQUEST INSPECTION METHODS
# =========================================================================

sub is_htmx {
    my ($self) = @_;
    return ($self->{in}->{'hx-request'} && $self->{in}->{'hx-request'} eq 'true') ? 1 : 0;
}

sub target {
    my ($self) = @_;
    return $self->{in}->{'hx-target'};
}

sub trigger_id {
    my ($self) = @_;
    return $self->{in}->{'hx-trigger'};
}

# =========================================================================
# RESPONSE MANIPULATION METHODS
# =========================================================================

sub res_retarget {
    my ($self, $selector) = @_;
    croak "CSS selector must be defined for res_retarget" unless defined $selector;
    $self->{out}->{'HX-Retarget'} = $selector;
    return $self;
}

sub res_reswap {
    my ($self, $strategy) = @_;
    croak "Swap strategy must be defined for res_reswap" unless defined $strategy;
    $self->{out}->{'HX-Reswap'} = $strategy;
    return $self;
}

sub res_trigger {
    my ($self, $event, $params) = @_;
    croak "Event name must be defined for res_trigger" unless defined $event;

    if (defined $params) {
        $self->{out}->{'HX-Trigger'} = encode_json({ $event => $params });
    } else {
        $self->{out}->{'HX-Trigger'} = $event;
    }
    return $self;
}

1;

__END__

=pod

=encoding utf-8

=head1 NAME

Uniform::HTMX - Extensible, framework-agnostic base layer for htmx communication

=head1 SYNOPSIS

This is an abstract base module. It should not be used directly. Instead, implement
or install a framework-specific driver subclass:

    # Inside a subclass (e.g. Uniform::HTMX::PAGI)
    package Uniform::HTMX::PAGI;
    use parent 'Uniform::HTMX';

    sub new {
        my ($class, $scope) = @_;
        my %raw_headers = ...; # Framework specific extraction

        my $self = bless { in => {}, out => {}, _ctx => $scope }, $class;
        $self->{in} = $self->_normalize_headers(\%raw_headers);
        return $self;
    }

    sub apply {
        my ($self) = @_;
        # Framework specific response injection using $self->{out}
    }

=head1 DESCRIPTION

C<Uniform::HTMX> provides a strict, unified interface for interacting with the
L<htmx client-side library|https://htmx.org>. By decoupling the htmx spec protocol
from core web frameworks, it prevents backend platform locking and standardizes
frontend interactions.

=head1 METHODS

=head2 Request Inspection

=over 4

=item is_htmx()

Returns C<1> if the incoming request was triggered by htmx (checks C<HX-Request> header),
otherwise returns C<0>.

=item target()

Returns the string ID or CSS selector of the target element sent by the browser via the
C<HX-Target> header, if present.

=item trigger_id()

Returns the ID of the specific frontend DOM element that triggered the request via the
C<HX-Trigger> request header.

=back

=head2 Response Manipulation

All modification methods return C<$self> to support fluent method chaining.

=over 4

=item res_retarget( $css_selector )

Overrides the client-side element target target for the incoming HTML swap. Maps to
the outbound C<HX-Retarget> HTTP header.

=item res_reswap( $strategy )

Overrides the layout swap strategy (e.g., C<'outerHTML'>, C<'innerHTML'>, C<'none'>).
Maps to the outbound C<HX-Reswap> HTTP header.

=item res_trigger( $event_name [, $params_hashref_or_arrayref ] )

Instructs htmx to launch a custom client-side JavaScript event upon receiving the
response fragment. If params are provided, they will be automatically serialized to
valid JSON format as required by the htmx specification. Maps to the outbound C<HX-Trigger>
HTTP header.

=back

=head1 EXTENDING UNIFORM::HTMX

To author a brand-new framework bridge distribution, construct your module namespace under
the C<Uniform::HTMX::*> hierarchy and declare C<Uniform::HTMX> as your parent.

Subclasses gain access to C<_normalize_headers( \%hash )>, which converts variant server token formats
(e.g., C<HTTP_HX_TARGET> or lowercase proxy variants) into clean, predictable keys.

=head1 AUTHOR

Your Name E<lt>you@cpan.orgE<gt>

=head1 LICENSE AND COPYRIGHT

This software is Copyright (c) 2026 by Your Name.

This is free software, licensed under:

  The Artistic License 2.0 (GPL Compatible)

=cut
