.PHONY: check
.SUFFIXES: .pod .man

POD2MAN ?= pod2man


check:
	prove t

.pod.man:
	$(POD2MAN) $< > $@
