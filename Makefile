project=nvim
target=quqiuzhu/nvim
version=v0.12.5

.PHONY: build dev commit test smoke deps lint

fmt:
	lua-format -i lua/*/*.lua

# 安装/同步插件（首次在新环境跑测试前执行）
deps:
	nvim --headless "+Lazy! sync" +qa

# 静态检查（luacheck，配置见 .luacheckrc）
lint:
	luacheck lua tests

# 单元测试（plenary.nvim busted 框架）
test:
	nvim --headless --noplugin -u tests/minimal_init.lua \
		-c "PlenaryBustedDirectory tests/ { minimal_init = 'tests/minimal_init.lua' }"

# 启动冒烟测试：真实配置 headless 启动，断言无 Lua 报错
smoke:
	@bash tests/smoke.sh


build:
	docker build --network host -f ./.devcontainer/nvim.Dockerfile -t ${target}:${version} ./.devcontainer

dev:
	@docker run -it --rm --name=nvim \
	--network=host  \
	-v ${PWD}:/root/.config/nvim \
	-v ${dir}:/data/ \
	-w /data/ \
	${target}:${version} bash

.PHONY: build dev commit
