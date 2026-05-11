PREFIX ?= /usr/local
BINDIR = $(PREFIX)/bin
SCRIPT = loopner
LINK = lpn

install:
	install -d $(BINDIR)
	install -m 755 $(SCRIPT) $(BINDIR)/
	test -L $(BINDIR)/$(LINK) || ln -sf $(BINDIR)/$(SCRIPT) $(BINDIR)/$(LINK)

uninstall:
	rm -f $(BINDIR)/$(SCRIPT) $(BINDIR)/$(LINK)

.PHONY: install uninstall
