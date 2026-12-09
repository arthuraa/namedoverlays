-- l3build configuration for namedoverlays.
--
--   l3build check   run the regression tests (testfiles/*.lvt)
--   l3build doc     typeset the example and the documentation
--   l3build ctan    run the tests, typeset the documentation and build the
--                   zip file to upload to CTAN
module = "namedoverlays"

sourcefiles  = {"namedoverlays.sty"}
installfiles = {"namedoverlays.sty"}

-- Documentation.  The example presentation is typeset first, because the
-- documentation includes its slides.
docfiles         = {"namedoverlays-example.tex"}
typesetdemofiles = {"namedoverlays-example.tex"}
typesetfiles     = {"namedoverlays-doc.tex"}
textfiles        = {"README.md"}
ctanreadme       = "README.md"

-- Tests.
testfiledir  = "testfiles"
checkengines = {"pdftex"}
stdengine    = "pdftex"
checkruns    = 1
