\version "2.26.0"

\paper {
  tagline = ##f
  print-first-page-number = ##t
}

\header {
  title = "Chords"
  composer = "Ciro Bermudez"
  instrument = "Guitar"
}

% ciro = \chordmode {
%   dis2:m7
%   cis:m7
%   b
%   a
%   gis:m
%   fis:m
%   e
% }

% A progression in E major built over an E-B pedal tone, with two voices
% descending diatonically through the E major scale from the 7th degree to the
% tonic.

% Relative to middle C, c' means C4 
guitar = \relative c' {
  \time 4/4
  \tempo 4 = 120

  <dis\4 fis\3 b,\2 e\1>2
  <cis\4 e\3 b\2 e\1>2
  <b\4 dis\3 b\2 e\1>2
  <a\4 cis\3 b\2 e\1>2
  <gis\4 b\3 b\2 e\1>2
  <fis\4 a\3 b\2 e\1>2
  <e\4 gis\3 b\2 e\1>2
  r2
}

guitarabsolute = {
  <dis'\4 fis'\3 b\2 e'\1>2
  <cis'\4 e'\3 b\2 e'\1>2

  <b\4 dis'\3 b\2 e'\1>2
  <a\4 cis'\3 b\2 e'\1>2

  <gis\4 b\3 b\2 e'\1>2
  <fis\4 a\3 b\2 e'\1>2
  <e\4 gis\3 b\2 e'\1>2
}

piece = {
  \guitar
  \guitarabsolute
}

\score {
  <<
    % \new ChordNames {
    %     \ciro
    % }

    \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
    } {
        \clef "treble_8"
        \piece
    }

    \new TabStaff {
        \piece
    }

  >>
  \layout { }
  \midi { }
}