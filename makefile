.PHONY: test 

test: 
	kitty -e nvim --clean -u ./test/minimal_init.lua

diff:
	diff --color=always ./lua/minibuf/ ~/.config/nvim/lua/minibuf/

sync: 
	cp -r ./lua/minibuf/* ~/.config/nvim/lua/minibuf/
