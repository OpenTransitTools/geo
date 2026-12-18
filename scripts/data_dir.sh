#
# clone subdirs from a tree
# https://stackoverflow.com/questions/600079/how-do-i-clone-a-subdirectory-only-of-a-git-repository/52269934#52269934
#
DDDIR=`dirname $0`

BASE_DIR=${1:-"${DDDIR}/../"}
BRANCH=${2:-"DEC_2026"}
DDIR_NAME=${3:-"data_dir"}

NAME="geoserver_data_dir"
URL="https://github.com/OpenTransitTools/${NAME}.git"

cd $BASE_DIR
rm -rf $DDIR_NAME $NAME
git clone -n --depth=1 --filter=tree:0 -b $BRANCH --single-branch $URL
cd $NAME
git sparse-checkout set --no-cone $DDIR_NAME
git checkout
mv $DDIR_NAME ../
cd ..
rm -rf $NAME
