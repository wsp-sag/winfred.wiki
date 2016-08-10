
The user's guide is written in Markdown and can be assembled into a PDF. It is not intended that regular users will need to execute this process, but it is documented here nonetheless.

The user's guide is a git repository that you must clone locally to build the
document. The pages are individual markdown chapters that are converted into
LaTeX files using [pandoc](http://pandoc.org); the files are subsequently
included in [winfred_usersguide.tex](winfred_usersguide.tex). The entire process is controlled by a makefile.

```sh
git clone https://github.com/pbsag/winfred.wiki.git
make all
```

This assumes that you have `pdflatex`, `pandoc`, and GNU make on your path.
