alias gti=git
alias cdr='cd $(realpath .)'

# elm support
alias elm-package='docker run -it --rm -v "$(pwd):/code" -w "/code" -e "HOME=/tmp" -u $UID:$GID codesimple/elm:0.18 package'
alias elm-make='docker run -it --rm -v "$(pwd):/code" -w "/code" -e "HOME=/tmp" -u $UID:$GID codesimple/elm:0.18 make'
alias elm-repl='docker run -it --rm -v "$(pwd):/code" -w "/code" -e "HOME=/tmp" -u $UID:$GID codesimple/elm:0.18 repl'
alias elm-test='docker run -it --rm -v "$(pwd):/code" -w "/code" -e "HOME=/tmp" -u $UID:$GID codesimple/elm:0.18 test'
alias elm-reactor='docker run -it --rm -v "$(pwd):/code" -w "/code" -e "HOME=/tmp" -p 8000:8000 -u $UID:$GID codesimple/elm:0.18 reactor -a 0.0.0.0'
alias elm-format='docker run -it -v "$(pwd)":/workdir -w /workdir unibeautify/elm-format'

# container top for docker
alias ctop='docker run --rm -ti --name=ctop  -v /var/run/docker.sock:/var/run/docker.sock quay.io/vektorlab/ctop:latest'


function dclean() {
	docker ps -a -q | xargs -0 --no-run-if-empty docker rm
	docker images -q --filter dangling=true| xargs -0 --no-run-if-empty  docker rmi
}

function godoc() {
	command godoc $@ | $PAGER
}
