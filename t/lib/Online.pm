package Online;

# Returns true if findagrave.com is reachable by automated clients
use strict;
use warnings;
use LWP::UserAgent;

sub site_available {
	my $ua = LWP::UserAgent->new(agent => 'Genealogy::FindaGrave-test', timeout => 20);
	$ua->env_proxy(1);
	my $resp = $ua->get('https://www.findagrave.com/memorial/search?firstname=john&lastname=smith&birthyear=1912');
	return $resp->is_success();
}

1;
