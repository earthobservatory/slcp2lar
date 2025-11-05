#!/bin/bash
BASE_PATH=$(dirname "${BASH_SOURCE}")
BASE_PATH=$(cd "${BASE_PATH}"; pwd)

##remove s1,s2,s3 folders
# rm -r s1
# rm -r s2
# rm -r s3
# inputs
#slcp_dir=$(readlink -f $1)
slcp_dir=$1
subswath=$2
rlks=$3
alks=$4

dirm=${slcp_dir}reference/IW${subswath}
dirf=${slcp_dir}fine_coreg/IW${subswath}
dirg=${slcp_dir}geom_reference/IW${subswath}

work_dir=$(pwd)

fout='S1-LAR_RM_M_T_20_s'${subswath}'_20'
mkdir fpm1
cd fpm1
mkdir ${fout}
cd ${fout}

echo 'my base path is: ' $BASE_PATH
$BASE_PATH/log_ratio.py -mdir ${dirm} -sdir ${dirf} -gdir ${dirg} -rlks ${rlks} -alks ${alks}

cd $work_dir
