CC ?= cc
CFLAGS ?= -O2 -Wall
PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin

TARGET = CPUpercent
SRC = cpupercent.c

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

install: $(TARGET)
	mkdir -p $(DESTDIR)$(BINDIR)
	install -Dm755 $(TARGET) $(DESTDIR)$(BINDIR)/$(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: all install clean
