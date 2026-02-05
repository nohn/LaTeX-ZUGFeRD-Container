FROM registry.gitlab.com/islandoftex/images/texlive:latest

COPY DEPENDS.txt .

RUN tlmgr update --self --all
