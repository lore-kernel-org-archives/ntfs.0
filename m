Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939992;
	b=ktiM0avv0qYbVpK8liZdBXd7PGU7Cs7NqJrb46K9HSG8PmfCX7qX7KUNXoMuGuDgv5j1
	 sePfrjD4ulLmuPPqcG5hR+ebtV4kJKIY+rX1wh80kCvPi5tS7dnufNCmVdcn5iqpD9q+Z
	 /R41UIYnxNeEcNccKjGb+bV/ktrTKObTESZm3vtKMgCtcam6ciPNYKEFnPphyC9zBzFTS
	 /yCmmDRZhKCHw4xIrOG6vRSPkD4I71xTlO8WTfmbyAHZjajalYjJ1GUlcdtOdIJq+GnhX
	 GwL3UfFYdGW17h5tCn/pxXM6MC7qyjG9AOnfutWzcpY/5OFUXbMItv9VV6e1c7ov1ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zIi8saCkHnaymf6hsyInaBzAeFGslHjvCo23W/8j9RE=;
	b=qHD9CJL2BfZF2I8Kab63zltu9YT/JTuoYSPqbGGCWGx9Gk55AG1c6MDlbYL69YmQpKQx
	 5/0Vt1E+t9ISywLNBce7qQDBni2wF2wZomPVwXFUNPbUZiWsa8d5+7Pthgu51mhjE1mQg
	 wCOUkOqr4LHFaQNJMyF2lLgJqrsSQjUjSNL2t2c7vBDnMr7ocwItdOkYz5nPRiGtUoSBd
	 kn/C25WIQkcMP/WHYUW8lTjRiRtILpH89fijRg9ErclUswkSkNid/kRi0uh2TUro5cITJ
	 JCh86VsmExl1TMSdni4MKadpWFVwAkbiCpdkjd9g4sv1U7NPTQLljC8GU/CblTk6m2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fBNbD8VD;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB528606A687
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 11:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB528606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fBNbD8VD
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5603d476bc8so7391481cf.1
        for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 03:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939989; x=1798544789; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zIi8saCkHnaymf6hsyInaBzAeFGslHjvCo23W/8j9RE=;
        b=fBNbD8VDI8eJ5IQwsj8yi2Fd+UimlN5dSonO9j2X8FkY0TnNrIh+xTByJSE0rvykn8
         qCbKr20pKRYjp3RDPpDoueI/NdG/ICKsqzraWUHh+/ewOiIg+9aYsVjNsS3wj5SXtuee
         1Qa/vlXzc+Qr8JLk7bPnj63TljkxZ706HNLr7uFrEtvh3a7eiUbU+tpdPjnGT7sVvpKd
         ZNvgn/AcWLjFs7TZLzvx7wmF0t5H8Qc8TrRAAhcR4ZUq4e980NmQqNh6O5n34iC5vV44
         3BjID+Rorn4Er6tdsfFjmvzfAPm9vpMBxoFJJOKRK8DIhfB0YpHMaG7+NLuBqFxunVe4
         ZXmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939989; x=1798544789;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zIi8saCkHnaymf6hsyInaBzAeFGslHjvCo23W/8j9RE=;
        b=Wouaj7O28JM+WyHPy/gk2YIADG5DL1uM2ArMh0JnCrFLYhWU87WDzEBgTI+85LI8sK
         NA5JJyrcqhijI0gpI/OJ8UoZAjPWvdSAR8BTiAnC6Qmvx44H1taX2L6KB8vTZ/taO8d9
         5UGWb+3+/e49Z4afMf+K1G3tOWOGVMAZY8rjosWrqHDVfd9U9FmlOM5oP6LcuU7Szntf
         QDmNVCTqS7ttDebcx+x2iTiOL1A5Hm+WkNRsnwNFSirBHoe52toZfr5LM0zAkQdQC0gb
         buWt+gaDCm/Da+KEuWUDvpU14S0RLMCNQvsgw5981zs7NrP2BL8B6lgTzcyTgqV35s7E
         pFrw==
X-Forwarded-Encrypted: i=1; AL+hErEm70AO3CbJMxgFAl000AdAaXqsF6Dgs1p1Gi9+SJ4H6PtxY/zHMn+gROQRbM4xXBlOkXu0@lists.linux.dev
X-Gm-Message-State: AB4q+uE2F2qnfpHGvIhSx7fw1CZb1hf5YQ+w0JDDW74iWBs0g+qqVLDh
	mot7rxL9BFQCVUeuDbosl6vtmb2Cy2RIouUxrlU/OxZfvqXNw8RUcxJb
X-Gm-Gg: AZFdTZdMbsM2VTTsaTdPsqnLEd7Wi1QkkE8WE8CkTH2HatlV1//6JGn4RTCHsX/fJCZ
	kRcEUtT2NGFqYDQTk+v/2gazD8bcCBmpRU3vNXVpni5tGQ9X8rcHH8EVOS8ulZINDcoTSazh2+Y
	rHbbCHEOfVEz4UhY0l2GUt5eoUQ6MF2ho42TXKeLhh/QvIoKlcqxywjnR/3Wl3yjGL8gc45i+b8
	zgLmJcKTddG1c29dnhaPWx5k1hBztN+gcj4HL8J21gLtqy+31IQAvxVgcjFLWjy+pqzl9gESm75
	m6/xbHTP1a0/HtLXtVWEeVl0v0yBEUMXYq3LaMFDXeg+2sxaVR/3Ta8tS/IABwKihvKFL/K3b7N
	TkKs2AIDnUhtD8FH+rx38xFSwl7Boo62ELoBFhamggr2mE04N6NHRGwOlnQ352i0ZvkP9YfOTaK
	9d4qdj6FAZKggRhcG7nHJ6B7WEXL4xczCapBjtU4xBH6uNFR/1A2IvnGj1Y56za557p20NSSOqR
	eW/5zc+YwUTMBew7OEP+dL92n4N7kAsF8FbkBuB0cvP7rLRBp5P8rh1brTKkBDTGqMT1PgmvrKU
	mRU7wkgBmOuHRCy5OktF8YV2+5HJNVuX48y1RUQ6Mk/czvKxvn++0WfNoR6gFf7ZH4+wPATmv72
	l7uURJ6m7N1eRccG77PT+uQRzP3J+sISckFIS+J+/OVSDHm/qnga1
X-Received: by 2002:a05:622a:1a9b:b0:55d:c011:7a7f with SMTP id d75a77b69052e-5608f46296amr32307581cf.22.1797939988747;
        Tue, 22 Dec 2026 03:46:28 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm81329971cf.13.2026.12.22.03.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:46:28 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev
Subject: [PATCH v2] ntfs: map all extents if the first one has a single cluster
Date: Tue, 22 Dec 2026 06:46:23 -0500
Message-ID: <20261222114623.154272-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

truncate() to a smaller size can replace data that the file should keep
with zeros, although it returns success. This happens if the first extent
of the file covers exactly one cluster, more extents follow, and the
runlist is not in memory yet, for example after a mount. Extending such a
file fails with EIO, and a write() to its second cluster with ERANGE.

Such a file is valid: when its MFT record is full, its mapping pairs
continue in other MFT records. ntfs3 made 14 of them in a test with 140
files that got hard links and then grew by one cluster at a time.

ntfs_mapping_pairs_decompress() ends the runlist of the first extent with
an LCN_RL_NOT_MAPPED element if more extents follow, but only if
highest_vcn is not zero. It takes zero as "there is a single extent", but
zero is also the highest_vcn of a first extent with one cluster. The
runlist then ends with LCN_ENOENT after that cluster, so
ntfs_attr_map_whole_runlist() skips all other extents and still marks the
runlist as fully mapped. On truncate, ntfs_rl_truncate_nolock() extends
this short runlist to the new size with a hole, and the hole is written to
the disk in place of the clusters of the file.

If highest_vcn is zero, use the number of decoded clusters and the
allocated size to see whether more extents follow. If so, the runlist of
the first extent now ends with an LCN_RL_NOT_MAPPED element.

If the other extents are missing on a damaged volume, that element stays,
but the checks at the end of ntfs_attr_map_whole_runlist() and
ntfs_read_inode_mount() skip a highest_vcn of zero and take the runlist as
complete. Make them refuse it if the runlist is still not mapped where the
next extent should start.

A highest_vcn of zero can also mean that it is not set. This is accepted as
before for a single extent of several clusters that covers the allocated
size. Refuse it in two cases that gave no error so far: in a later extent,
which can never end at VCN 0, and in a first extent of several clusters
that ends before the allocated size.

The problem was found by an AI assistant (Claude) that looked for the
cause of a failed stress test. It also wrote the fix and this message.
An automatic review by sashiko-bot found the gap in the two checks, and
Ernest Borowski pointed out the two cases with a wrong length.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
Changes in v2:
- ntfs_attr_map_whole_runlist() and ntfs_read_inode_mount() now refuse a
  runlist that is still not mapped after a first extent of one cluster,
  as the sashiko-bot review of v1 found and proposed.
- ntfs_mapping_pairs_decompress() now refuses a highest_vcn of zero in a
  later extent, and in a first extent of several clusters that ends before
  the allocated size. Ernest Borowski pointed out both cases.
- Rebased on ntfs-next d2faffaa16da.
Thanks to both.

v1: Message-ID <20261220051805.3370732-1-rich.varone271@gmail.com>

Tested in QEMU on x86_64 with KASAN and lockdep. The script of v1, 4 KiB
clusters, ntfs3 makes the files:

                                  files that lost data
  ntfs-next d2faffaa16da          14 of 140
  ntfs-next with this patch        0 of 140
  v7.4                            14 of 140
  v7.4 with this patch             0 of 140

The script below makes damaged images from nothing; its header describes
them. ntfs should refuse to truncate the file in 1, 3 and 4, and to mount
image 2:

                                  1        2        3        4
  ntfs-next d2faffaa16da          -        -        -        -
  ntfs-next with v1               refused  -        -        -
  ntfs-next with this patch       refused  refused  refused  refused
  v7.4                            -        -        -        -
  v7.4 with this patch            refused  refused  refused  refused

Refused means that ftruncate() or mount() fails, - means that it returns
success. In 5, a single extent whose highest_vcn is not set still works on
all of them.

In image 3 only highest_vcn is wrong and the mapping pairs are whole.
ntfs could read such a file before; with this patch, reading past its
first extent fails with EIO.

On ntfs-next the kernel log of these runs has no KASAN or lockdep report.
On v7.4 every boot warns in mm/slab_common.c, as ntfs3 and ntfs both create
a kmem_cache named ntfs_inode_cache, and a truncate can give a lockdep
report on &ni->extent_lock and &mft_ni_runlist_lock_key, with or without
this patch.

Not tested: other architectures and a full xfstests run.

The script:

#!/bin/sh
# SPDX-License-Identifier: GPL-2.0
#
# ntfs: damaged attributes pass as complete if the highest VCN of an extent
# is zero.
#
# The script makes damaged images from nothing. ntfs must refuse 1 to 4 and
# accept 5:
# 1. ntfs3 makes files as the script of v1 does, so that in some of them the first
#    extent of the data has one cluster and a second extent follows in another
#    MFT record. The script removes the second extent from the attribute list
#    of one such file. ntfs then truncates the file: this must fail.
# 2. mkntfs with 64 KiB clusters makes $MFT a single extent of one cluster.
#    The script raises its allocated size to two clusters in $MFT and $MFTMirr,
#    as if the extent with the second cluster was lost. ntfs must refuse to
#    mount the image.
# 3. The file of 1 again, but with its second extent still in the list. The
#    script only sets the highest VCN of that extent to zero, which its mapping
#    pairs contradict. The truncate must fail.
# 4. ntfs3 makes a file of 5 clusters in one extent. The script sets the
#    highest VCN to zero and the length of the run to 2 clusters. The truncate
#    must fail.
# 5. Another such file, but only the highest VCN is set to zero. This is not
#    seen as damage: a highest VCN of zero can mean that it is not set. ntfs
#    must read the file and truncate it with the right contents.
#
# Run it as root on a test machine. It needs the drivers ntfs and ntfs3 (with
# NTFS_FS=y, ntfs3 can only be a module), a free loop device, and mkntfs,
# ntfsinfo and ntfscat from ntfs-3g or ntfsprogs-plus. It only uses image files
# in a new temporary folder and removes them at the end. It takes 1 to 2
# minutes on a debug kernel.
#
# Exit status: 0 = all as above, 1 = at least one is not, 2 = cannot tell.

dir=$(mktemp -d) || exit 2
mnt=$dir/mnt rec=$dir/rec clu=4096 big=65536

cleanup() {
	umount "$mnt" 2> /dev/null
	rm -rf --one-file-system "$dir"
}
trap cleanup EXIT
trap 'exit 2' INT TERM
cannot_tell() { echo "CANNOT TELL: $*"; exit 2; }
# up <driver> [options]: mount $img, 1 if it is refused; -i: no ntfs-3g helper
up() {
	mount -i -t "$1" -o "loop${2:+,$2}" "$img" "$mnt" 2> /dev/null || return 1
	grep -q " $mnt $1 " /proc/mounts || cannot_tell "no $1 mount"
}
down() { umount "$mnt" || cannot_tell "umount failed"; }

# u <file> <offset> <bytes>: the little-endian number at <offset> of <file>
u() { od -An -t u"$3" -j "$2" -N "$3" "$1" | tr -d ' '; }
# le <file> <offset> <bytes>: the same for any number of bytes
le() {
	v=0 s=0
	for b in $(od -An -t u1 -j "$2" -N "$3" "$1"); do
		v=$((v + (b << s))) s=$((s + 8))
	done
	echo $v
}
# put <offset> <bytes> <value>: write <value> little-endian at <offset> of $img
put() {
	v=$3 i=0 s=
	while [ $i -lt "$2" ]; do
		s="$s\\$(printf %03o $((v & 255)))"
		v=$((v >> 8)) i=$((i + 1))
	done
	# shellcheck disable=SC2059
	printf "$s" | dd of="$img" bs=1 seek="$1" conv=notrunc 2> /dev/null
}
# get <offset> <number>: copy the MFT record <number> at <offset> of $img to
# $rec, with its update sequence applied. Records with the update sequence at
# byte 42 have no record number: ntfs3 makes such records on a volume of mkntfs.
get() {
	dd if="$img" of="$rec" bs=1024 skip="$1" count=1 iflag=skip_bytes \
		2> /dev/null || cannot_tell "cannot read MFT record $2"
	[ "$(od -An -c -N4 "$rec" | tr -d ' ')" = FILE ] ||
		cannot_tell "no MFT record at byte $1"
	usa=$(u "$rec" 4 2) i=1
	[ "$usa" -lt 48 ] || [ "$(u "$rec" 44 4)" = "$2" ] ||
		cannot_tell "the MFT record at byte $1 is not number $2"
	while [ $i -lt "$(u "$rec" 6 2)" ]; do
		dd if="$rec" of="$rec" bs=1 skip=$((usa + 2 * i)) \
			seek=$((i * 512 - 2)) count=2 conv=notrunc 2> /dev/null
		i=$((i + 1))
	done
}
# attr <type>: set a to the offset in $rec of the first attribute of <type>
attr() {
	a=$(u "$rec" 20 2)
	while [ "$a" -lt 1016 ]; do
		[ "$(u "$rec" "$a" 4)" = "$1" ] && return
		len=$(u "$rec" $((a + 4)) 4)
		[ "$len" -gt 0 ] || break
		a=$((a + len))
	done
	cannot_tell "no attribute $1 in the MFT record"
}
# edit <record offset> <offset in record> <bytes> <value>: write a field of an
# MFT record on the image, if it does not hold a place of the update sequence
edit() {
	i=$2
	while [ "$i" -lt $(($2 + $3)) ]; do
		[ $((i % 512)) -lt 510 ] || cannot_tell "field at $2 holds byte $i"
		i=$((i + 1))
	done
	put $(($1 + $2)) "$3" "$4"
}
# where <number>: set o to the byte offset of MFT record <number> in $img
where() {
	o=
	while read -r vcn lcn len; do
		b=$(($1 * 1024 - vcn * clu))
		[ $b -ge 0 ] && [ $b -lt $((len * clu)) ] && o=$((lcn * clu + b))
	done <<-EOF2
	$(ntfsinfo -v -i 0 "$img" | awk '/^Dumping attribute/ { d = $3 == "$DATA" }
		d && $1 ~ /^0x/ && NF == 3')
	EOF2
	[ -n "$o" ] || cannot_tell "MFT record $1 is not in the runlist of \$MFT"
}

# number <file>: set n to the number of the MFT record of <file> in $img
number() {
	n=$(ntfsinfo -F "$1" "$img" 2> /dev/null | awk '/^Dumping Inode/ { print $3; exit }')
	[ -n "$n" ] || cannot_tell "no MFT record number of $1"
}
# pairs: after attr, set mp to the offset in $rec of the mapping pairs, and
# next to the offset after the first run
pairs() {
	[ "$(u "$rec" $((a + 8)) 1)" = 1 ] || cannot_tell "the attribute is resident"
	mp=$((a + $(u "$rec" $((a + 32)) 2)))
	h=$(u "$rec" $mp 1)
	next=$((mp + 1 + (h & 15) + (h >> 4)))
}
# shorten <file> <bytes>: ntfs truncates <file> of $img; set r to the result
shorten() {
	if ! up ntfs; then
		r="mount refused"
		return
	fi
	if truncate -s "$2" "$mnt/$1" 2> "$dir/err"; then
		r="truncate not refused"
	else
		r="truncate refused: $(cat "$dir/err")"
	fi
	down
}

for tool in mkntfs ntfsinfo ntfscat od dd cmp losetup; do
	command -v $tool > /dev/null || cannot_tell "$tool is missing"
done
mkdir "$mnt"

# 1. ntfs3 makes the files, as in the script of v1
img=$dir/img1
truncate -s 256M "$img"
mkntfs -F -Q -c $clu "$img" > "$dir/log" 2>&1 || cannot_tell "mkntfs failed"
up ntfs3 || cannot_tell "ntfs3 cannot mount image 1"
files=
mkdir "$mnt/links"
for cluster in 0 1 2 3 4 5 6; do
	for links in 1 2 3 4 5 6 7; do
		for len in $(seq 12 2 50); do
			f=f$links-$len
			yes "$f, cluster $cluster" | head -c $clu > "$dir/block"
			dd if="$dir/block" of="$mnt/$f" bs=$clu seek=$cluster \
				conv=notrunc,fsync 2> /dev/null ||
				cannot_tell "write with ntfs3 failed"
			[ $cluster = 0 ] || continue
			files="$files $f"
			for i in $(seq $((7 + links))); do
				[ "$i" -le 7 ] && n=62 || n=$len
				ln "$mnt/$f" "$mnt/links/$(printf "%-${n}s" "$f-$i" | tr ' ' x)" ||
					cannot_tell "ln with ntfs3 failed"
			done
		done
	done
done
down
up ntfs || cannot_tell "ntfs cannot mount the undamaged image 1"
down
cp --sparse=always "$img" "$dir/img3"

# find a file with a first extent of one cluster and a second and last
# extent; remove the entry of the second extent from its attribute list
shape=$(for f in $files; do
	ntfsinfo -v -F "$f" "$img" 2> /dev/null | awk -v f="$f" '
		/^Dumping attribute/ { data = $3 == "$DATA" }
		data && /Lowest VCN/ { low = $3; if (low == 1) second = 1 }
		data && /Highest VCN/ && low == 0 && $3 == 0 { first = 1 }
		END { if (first && second) printf "%s ", f }'
done)
victim='' al=$dir/al
for f in $shape; do
	n=$(ntfsinfo -F "$f" "$img" 2> /dev/null | awk '/^Dumping Inode/ { print $3; exit }')
	[ -n "$n" ] || continue
	ntfscat -a 0x20 -i "$n" "$img" > "$al" 2> /dev/null || continue
	# the first entry is $STANDARD_INFORMATION, always in the base record
	[ "$(u "$al" 0 4)" = 16 ] && [ "$(u "$al" 16 4)" = "$n" ] ||
		cannot_tell "MFT record $n is not the base record of $f"
	# the unnamed $DATA has exactly two entries, of lowest VCN 0 and 1; ntfs3
	# puts entries of other types after them
	e=0 end=$(wc -c < "$al") cut='' more='' ext=''
	while [ $e -lt "$end" ]; do
		len=$(u "$al" $((e + 4)) 2)
		[ "$len" -gt 0 ] || cannot_tell "attribute list entry of length 0"
		if [ "$(u "$al" $e 4)" = 128 ] && [ "$(u "$al" $((e + 6)) 1)" = 0 ]; then
			case $(u "$al" $((e + 8)) 8) in
			0) ;;
			1) cut=$e cutlen=$len ext=$(u "$al" $((e + 16)) 4) ;;
			*) more=1 ;;
			esac
		fi
		e=$((e + len))
	done
	[ -n "$cut" ] && [ -z "$more" ] || continue
	where "$n"
	get "$o" "$n"
	attr 32
	# with this many names the list is not resident: take its first run
	[ "$(u "$rec" $((a + 8)) 1)" = 1 ] || continue
	mp=$((a + $(u "$rec" $((a + 32)) 2)))
	h=$(u "$rec" $mp 1)
	run=$(le "$rec" $((mp + 1)) $((h & 15)))
	lcn=$(le "$rec" $((mp + 1 + (h & 15))) $((h >> 4)))
	[ "$lcn" -gt 0 ] && [ $((run * clu)) -ge "$end" ] || continue
	# write the list without the entry, then shrink its data size
	{
		head -c "$cut" "$al"
		tail -c +$((cut + cutlen + 1)) "$al"
		head -c "$cutlen" /dev/zero
	} > "$al.new"
	dd if="$al.new" of="$img" bs=1 seek=$((lcn * clu)) conv=notrunc \
		2> /dev/null || cannot_tell "cannot write the attribute list"
	edit "$o" $((a + 48)) 8 $((end - cutlen))
	edit "$o" $((a + 56)) 8 $((end - cutlen))
	victim=$f
	break
done
echo "files whose first extent has one cluster: $(echo "$shape" | wc -w)"
[ -n "$victim" ] || cannot_tell "none of them has exactly two extents"
echo "1. $victim (MFT record $n): the attribute list no longer has its second extent"

shorten "$victim" $((2 * clu + 100))
r1=$r
echo "1. $r1"

# 2. $MFT of one cluster claims a second one, in $MFT and in $MFTMirr
img=$dir/img2
truncate -s 256M "$img"
mkntfs -F -Q -c $big "$img" >> "$dir/log" 2>&1 || cannot_tell "mkntfs -c $big failed"
up ntfs ro || cannot_tell "ntfs cannot mount the undamaged image 2"
down
mft=$(($(u "$img" 48 8) * big)) mirr=$(($(u "$img" 56 8) * big))
get "$mirr" 0
cp "$rec" "$dir/mirr"
get "$mft" 0
cmp -s "$rec" "$dir/mirr" || cannot_tell "\$MFTMirr differs from \$MFT"
attr 128
[ "$(u "$rec" $((a + 24)) 8)" = 0 ] && [ "$(u "$rec" $((a + 40)) 8)" = $big ] ||
	cannot_tell "\$MFT is not a single extent of one cluster"
edit "$mft" $((a + 40)) 8 $((2 * big))
edit "$mirr" $((a + 40)) 8 $((2 * big))
echo "2. \$MFT: allocated size raised from 1 to 2 clusters of $big bytes"
if up ntfs ro; then
	ls "$mnt" > /dev/null
	r2="mount not refused"
	down
else
	r2="mount refused"
fi
echo "2. $r2"

# 3. the same file in a copy without damage 1: its second extent, in the MFT
# record $ext, has highest VCN 0
img=$dir/img3
where "$ext"
get "$o" "$ext"
attr 128
[ "$(u "$rec" $((a + 16)) 8)" = 1 ] || cannot_tell "MFT record $ext does not hold the second extent"
[ "$(u "$rec" $((a + 24)) 8)" -gt 0 ] || cannot_tell "the second extent already has highest VCN 0"
edit "$o" $((a + 24)) 8 0
echo "3. $victim: highest VCN of the second extent set to 0"
shorten "$victim" $((2 * clu + 100))
r3=$r
echo "3. $r3"

# 4. and 5. two files of 5 clusters in one extent, with highest VCN 0
img=$dir/img4
truncate -s 64M "$img"
mkntfs -F -Q -c $clu "$img" >> "$dir/log" 2>&1 || cannot_tell "mkntfs failed"
up ntfs3 || cannot_tell "ntfs3 cannot mount image 4"
seq 100000 | head -c $((5 * clu)) > "$dir/data"
for f in short unset; do
	dd if="$dir/data" of="$mnt/$f" bs=$((5 * clu)) conv=fsync 2> /dev/null ||
		cannot_tell "write with ntfs3 failed"
done
down
for f in short unset; do
	number $f
	where "$n"
	get "$o" "$n"
	attr 128
	pairs
	[ "$(u "$rec" $((a + 24)) 8)" = 4 ] && [ "$(u "$rec" $((a + 40)) 8)" = $((5 * clu)) ] &&
		[ "$(u "$rec" $((mp + 1)) 1)" = 5 ] && [ "$(u "$rec" $next 1)" = 0 ] ||
		cannot_tell "$f is not one run of 5 clusters"
	edit "$o" $((a + 24)) 8 0
	[ $f = unset ] || edit "$o" $((mp + 1)) 1 2
done
echo "4. short: one extent with highest VCN 0, 2 of 5 allocated clusters"
shorten short $((2 * clu + 100))
r4=$r
echo "4. $r4"
echo "5. unset: one extent with highest VCN 0, 5 of 5 allocated clusters"
r5="read and truncated"
up ntfs || cannot_tell "ntfs cannot mount image 4"
cmp -s "$dir/data" "$mnt/unset" || r5="not read right"
down
shorten unset $((2 * clu + 100))
[ "$r" = "truncate not refused" ] || r5=$r
up ntfs || cannot_tell "ntfs cannot mount image 4 again"
head -c $((2 * clu + 100)) "$dir/data" | cmp -s - "$mnt/unset" || r5="$r5, then wrong contents"
down
echo "5. $r5"

case "$r1 / $r2 / $r3 / $r4" in
*"not refused"*) echo "FAIL"; exit 1;;
esac
[ "$r5" = "read and truncated" ] || { echo "FAIL"; exit 1; }
echo "PASS"

 fs/ntfs/attrib.c  |  2 +-
 fs/ntfs/inode.c   |  4 +++-
 fs/ntfs/runlist.c | 16 +++++++++++-----
 3 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ab27cc1dc78..b3dbe387c20e 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3540,7 +3540,7 @@ int ntfs_attr_map_whole_runlist(struct ntfs_inode *ni)
 		ntfs_error(sb, "Couldn't find attribute for runlist mapping");
 		goto err_out;
 	}
-	if (not_mapped && highest_vcn && highest_vcn != last_vcn - 1) {
+	if (not_mapped && highest_vcn != last_vcn - 1) {
 		err = -EIO;
 		ntfs_error(sb,
 			"Failed to load full runlist: inode: %llu highest_vcn: 0x%llx last_vcn: 0x%llx",
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index e2618ef8426a..202a42ec089d 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2374,7 +2374,9 @@ int ntfs_read_inode_mount(struct inode *vi)
 		ntfs_error(sb, "$MFT/$DATA attribute not found. $MFT is corrupt. Run chkdsk.");
 		goto put_err_out;
 	}
-	if (highest_vcn && highest_vcn != last_vcn - 1) {
+	if ((highest_vcn && highest_vcn != last_vcn - 1) ||
+	    (!highest_vcn &&
+	     ntfs_rl_vcn_to_lcn(ni->runlist.rl, next_vcn) == LCN_RL_NOT_MAPPED)) {
 		ntfs_error(sb, "Failed to load the complete runlist for $MFT/$DATA. Run chkdsk.");
 		ntfs_debug("highest_vcn = 0x%llx, last_vcn - 1 = 0x%llx",
 				(unsigned long long)highest_vcn,
diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 2399f4b08532..7d8a609ad42e 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1018,10 +1018,11 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
 		goto io_error;
 	/*
 	 * If there is a highest_vcn specified, it must be equal to the final
-	 * vcn in the runlist - 1, or something has gone badly wrong.
+	 * vcn in the runlist - 1, or something has gone badly wrong.  Only the
+	 * first extent can have a highest_vcn of zero.
 	 */
 	deltaxcn = le64_to_cpu(attr->data.non_resident.highest_vcn);
-	if (unlikely(deltaxcn && vcn - 1 != deltaxcn)) {
+	if (unlikely((deltaxcn || lowest_vcn) && vcn - 1 != deltaxcn)) {
 mpa_err:
 		ntfs_error(vol->sb, "Corrupt mapping pairs array in non-resident attribute.");
 		goto err_out;
@@ -1034,10 +1035,13 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
 				vol->cluster_size - 1) >>
 				vol->cluster_size_bits) - 1;
 		/*
-		 * A highest_vcn of zero means this is a single extent
-		 * attribute so simply terminate the runlist with LCN_ENOENT).
+		 * A highest_vcn of zero means that it is not set, or that this
+		 * extent has a single cluster.  More extents can follow in the
+		 * second case, and the allocated size tells.  In the first case
+		 * this is the only extent, so it has to cover the allocated
+		 * size: simply terminate the runlist with LCN_ENOENT.
 		 */
-		if (deltaxcn) {
+		if (deltaxcn || (vcn == 1 && max_cluster > 0)) {
 			/*
 			 * If there is a difference between the highest_vcn and
 			 * the highest cluster, the runlist is either corrupt
@@ -1058,6 +1062,8 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
 					   deltaxcn, max_cluster);
 				goto mpa_err;
 			}
+		} else if (unlikely(vcn <= max_cluster)) {
+			goto mpa_err;
 		}
 		rl[rlpos].lcn = LCN_ENOENT;
 	} else /* Not the base extent. There may be more extents to follow. */
-- 
2.56.1

