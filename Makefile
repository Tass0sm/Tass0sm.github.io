WEB_ROOT = .
GIT_COMMAND = git --git-dir $(WEB_ROOT)/Tass0sm.github.io.git --work-tree $(WEB_ROOT)/site

DEPS_DIR = .deps
UNAME := $(shell uname -s)

ifeq ($(UNAME),Darwin)
# /usr is read-only on macOS; Homebrew's guile also needs pkg-config pointed at it.
PREFIX = /usr/local
CONFIGURE_ENV = PKG_CONFIG_PATH=$(shell brew --prefix 2>/dev/null)/lib/pkgconfig
else
PREFIX = /usr
CONFIGURE_ENV =
endif

all: build

# Install the build toolchain (mirrors .github/workflows). Debian/Ubuntu or macOS.
deps:
ifeq ($(UNAME),Darwin)
	brew install guile gperf texinfo autoconf automake libtool pkgconf wget git
else
	sudo apt update
	sudo apt install -y guile-3.0 guile-3.0-dev guile-3.0-libs gperf texinfo \
		autoconf automake libtool pkg-config make wget git
endif
	mkdir -p $(DEPS_DIR)
	cd $(DEPS_DIR) && \
		{ [ -d guile-commonmark ] || git clone https://github.com/OrangeShark/guile-commonmark.git; } && \
		cd guile-commonmark && ./bootstrap && $(CONFIGURE_ENV) ./configure --prefix=$(PREFIX) && make && sudo make install
	cd $(DEPS_DIR) && \
		wget -nc https://download.savannah.nongnu.org/releases/guile-reader/guile-reader-0.6.3.tar.gz && \
		tar xf guile-reader-0.6.3.tar.gz && \
		cd guile-reader-0.6.3 && $(CONFIGURE_ENV) ./configure --prefix=$(PREFIX) && make && sudo make install
	cd $(DEPS_DIR) && \
		wget -nc https://files.dthompson.us/haunt/haunt-0.2.6.tar.gz && \
		tar xf haunt-0.2.6.tar.gz && \
		cd haunt-0.2.6 && $(CONFIGURE_ENV) ./configure --prefix=$(PREFIX) && make && sudo make install
ifeq ($(UNAME),Darwin)
	@echo
	@echo "Homebrew's guile does not search $(PREFIX). Add to your shell profile:"
	@echo '  export GUILE_LOAD_PATH="$(shell brew --prefix)/share/guile/site/3.0:$(PREFIX)/share/guile/site/3.0"'
	@echo '  export GUILE_LOAD_COMPILED_PATH="$(shell brew --prefix)/lib/guile/3.0/site-ccache:$(PREFIX)/lib/guile/3.0/site-ccache"'
	@echo '  export GUILE_EXTENSIONS_PATH="$(PREFIX)/lib/guile/3.0/extensions"'
endif

build:
	haunt build

view:
	firefox site/index.html

deploy:
	git subtree push --prefix site origin gh-pages

.PHONY: all deps build view deploy
