WEB_ROOT = .
GIT_COMMAND = git --git-dir $(WEB_ROOT)/Tass0sm.github.io.git --work-tree $(WEB_ROOT)/site

DEPS_DIR = .deps
PREFIX = /usr

all: build

# Install the build toolchain (mirrors .github/workflows). Debian/Ubuntu only.
deps:
	sudo apt update
	sudo apt install -y guile-3.0 guile-3.0-dev guile-3.0-libs gperf texinfo \
		autoconf automake libtool pkg-config make wget git
	mkdir -p $(DEPS_DIR)
	cd $(DEPS_DIR) && \
		{ [ -d guile-commonmark ] || git clone https://github.com/OrangeShark/guile-commonmark.git; } && \
		cd guile-commonmark && ./bootstrap && ./configure --prefix=$(PREFIX) && make && sudo make install
	cd $(DEPS_DIR) && \
		wget -nc https://download.savannah.nongnu.org/releases/guile-reader/guile-reader-0.6.3.tar.gz && \
		tar xf guile-reader-0.6.3.tar.gz && \
		cd guile-reader-0.6.3 && ./configure --prefix=$(PREFIX) && make && sudo make install
	cd $(DEPS_DIR) && \
		wget -nc https://files.dthompson.us/haunt/haunt-0.2.6.tar.gz && \
		tar xf haunt-0.2.6.tar.gz && \
		cd haunt-0.2.6 && ./configure --prefix=$(PREFIX) && make && sudo make install

build:
	haunt build

view:
	firefox site/index.html

deploy:
	git subtree push --prefix site origin gh-pages

.PHONY: all deps build view deploy
