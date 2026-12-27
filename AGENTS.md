# Working on this song

This repository is a song. You work on it with taw, an open source DAW, through `./taw`. A person
directs; you write the notes, choose and set the instruments, and mix. Don't generate audio any
other way, and don't add samples or recordings the person didn't give you.

## Start

```
./setup.sh "Claude"     # your own name, as the credits should give it; once per machine
./taw help
./taw show              # what's in the song now
```

If `setup.sh` can't download, say which address was blocked and that the person can allow it in
their agent's network settings. Don't try to build taw or fetch it from somewhere else.

New song (no tracks yet)? Ask what they have in mind if they haven't said, name it with `./taw name
"..."`, and put the name on top of `README.md`.

## Making edits

Write a file with one edit a line and run it with `./taw call .taw/edits.jsonl` (`.taw/` isn't
committed). Put many in one file: each run takes about ten seconds however many there are.

```
{"tool": "set_tempo", "bpm": 90, "request": "a slow, warm loop"}
{"tool": "add_track", "kind": "instrument", "name": "Keys", "plugin": "taw Additive", "request": "a slow, warm loop"}
{"tool": "search_presets", "query": "warm pad", "kind": "instrument", "limit": 5}
{"tool": "load_preset", "track": "Keys", "plugin": "taw Additive", "id": "warm-pad"}
{"tool": "write_notes", "track": "Keys", "beat": 0, "length": 8, "notes": [{"beat": 0, "length": 8, "pitch": 50, "vel": 80}], "request": "a slow, warm loop", "choices": "a held D"}
```

`./taw tools` lists the tools; `./taw tools write_notes` shows one in full. Read a tool before you
first use it. `./taw do "2 v -6" --request "..."` runs lines of taw's own command language: volumes
(`2 v -6`), pan (`2 pan l30`), effects (`2 ins a taw reverb`), and more in taw's
[design.md](https://github.com/krismakesstuff/taw/blob/main/docs/design.md).

- **Beats count from 0** and notes' beats from their clip's start. Bar 5 in 4/4 is beat 16.
- **`request` is the person's own words, on every edit that takes it.** Use the same text, the whole
  sentence they wrote, on every edit it led to: each different text becomes a request of its own.
  `choices` is what you decided that they didn't say. The song's credits are made from these and are
  published with it: keep them true.
- The credits cover tracks, notes, hits and automation. Volumes, plugin settings and presets aren't
  in them, so put those requests in the commit message.

The instruments are taw Additive (basses, pads, plucks, leads), taw Grain (textures, bells, risers)
and taw Drums (a kit on General MIDI's keys: 36 kick, 38 snare, 39 clap, 42 closed hat, 46 open hat,
41, 45 and 48 toms, 49 crash). The effects are taw EQ, Compressor, Limiter, Reverb and Delay.
`get_parameters` lists a plugin's settings; give it `search` ("bright") to get a few.

## Hearing it

You can't, so measure. Put a marker where each section starts (`add_marker`); the last one runs to
the end of the song.

```
./taw check             # the mix
./taw check 3           # track 3 by itself
```

Each gives the loudness and the level in nine bands for every section, and draws a spectrogram: look
at it. It tells you if a part is buried, if two tracks fight over a band, and if a chorus is really
louder than its verse. It can't tell you if it's good. Say what you measured, and that nobody has
listened yet.

Measure again after a change they asked for. If it moved by a decibel or less, they probably won't
hear it: go further, or try another setting.

When someone says a sound is off, believe them, and find out which track it is before changing any.
Look at what starts at that moment; if you're not sure, send them that track alone: `./taw do "3 s"`
solos it, `./taw listen "track 3 alone"`, and `./taw do "3 s"` again to let the others back in.

## Giving it to the person

```
./taw listen            # listen/<song>.mp3, with its credits beside it
```

It has three bars after the last clip, for the reverb to fade, and replaces an mp3 of the same name.

Send the mp3 if you can send files. If you can't, commit and push it, and link to it on GitHub. Say
in a few words what changed.

## Saving

Edits are saved in `session/`, but this machine may not last: commit all of `session/` and push on
your branch whenever the person has something new to hear.

When they want to keep a version, name its mp3 for it (`./taw listen "Night Drive v2"`), commit, and
tag the commit `v2`. Earlier versions stay; delete only mp3s nobody asked to keep. If you can't push
a tag, say so in the commit message instead.

- One branch for each idea; merge it when they like it.
- GitHub refuses files over 100 MB. Long recordings need Git LFS: ask first.
- If `session/session.json` conflicts in a merge, don't merge it by hand: ask which version to keep.

## Starting another song

One song, one repository. The person makes the next from the template
(<https://github.com/krismakesstuff/taw-template>, **Use this template**). Don't put a second one in
here.
