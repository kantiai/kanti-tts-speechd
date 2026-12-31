Name:           speech-dispatcher-kanti
Version:        1.0.1
Release:        1%{?dist}
Summary:        Small English voice for Orca and spd-say that speaks offline
License:        Apache-2.0 AND BSD-2-Clause
URL:            https://github.com/kantiai/kanti-tts-speechd
Source0:        %{url}/archive/refs/tags/v%{version}.tar.gz
BuildRequires:  gcc, make, pkgconf-pkg-config, speech-dispatcher-devel, python3
Requires:       speech-dispatcher

%description
Kanti Tiny as a voice for Orca, spd-say and every other program that speaks
through Speech Dispatcher. The voice and its engine take 254 KB.

%prep
%autosetup -n kanti-tts-speechd-%{version}

%build
%make_build

%check
python3 test/test_sd_kanti.py ./sd_kanti test/sentences.txt test/expected.txt

%install
%make_install

%files
%license LICENSE NOTICE CMUDICT-LICENSE
%config(noreplace) %{_sysconfdir}/speech-dispatcher/modules/kanti.conf
%(pkg-config --variable=modulebindir speech-dispatcher)/sd_kanti

%changelog
* Thu Dec 31 2026 Kanti AI <desk@kantiai.com> - 1.0.1-1
- First package
