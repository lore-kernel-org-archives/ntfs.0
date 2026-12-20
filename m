Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743892;
	b=wtJ8niZ4DtEAC99pWUU5VCLuYk9HFzWNuIjGolZEiWAEExJqoA7zQu8WHK+wGFlZOhKJ
	 E0h2cyTZx2ahJ2wmg1Gm9lKPUa88x4LxioYIEigHxlnYVde06BzcR6D4nXm4QvDjQQVoe
	 J1qhI4xhKDWgJndUaW8V1ph7plY/KZXuZ64LrOoFJmHyHBzvb3eAjree4CatPqdeYDPsU
	 lCv5kyQTfpMnNGJTyd6wpwOL/4bMXdePVWjyCZRjxrnpbtPFxg11NPxxLrQRtaInsPYSa
	 gIe93cCQyNnQK529XA9ZVvTeO0fTgZLW9fyaaX6HJL62f2EVJRUcbyQ4yv5/28IPDRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XyklR217KGozISi4emA7sCKGEyRcVDOX3di0q3KNxlg=;
	b=z2MkrohnpFoLMOEQ8b02LQBlc6YJQamJJhwzsDJyCos0/N1nfWDCHRyoa60LppgELTpA
	 iljPmWy+4nfQtkSxxQKL4bn9idsC/nKA+fMnHEmAWRzeHNC7FSrTAHop52EiwmcGjn3bn
	 HIQv/58GxAeTCOPaPJFmJonFt7GMgZjXFrn2zlTkURCZ19zviau28oqRxDb5B8X9NUN+E
	 Ymkl9tpGkyCvD/qFSbUMkYpRCudDHK7eaEdYGUUrDnoL3428tZbGG/P39OvB9nuhnoAiS
	 eerHMLsXWZMihCM9rTsZv7bO80tx5KLSk5Jhc7JZ4QAAgSZEG6JRM7iyaenh/Emn08w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAedxQSi;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A0E606A31A
	for <ntfs@lists.linux.dev>; Sun, 20 Dec 2026 05:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAedxQSi
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5606ff21b94so8495111cf.0
        for <ntfs@lists.linux.dev>; Sat, 19 Dec 2026 21:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743890; x=1798348690; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyklR217KGozISi4emA7sCKGEyRcVDOX3di0q3KNxlg=;
        b=IAedxQSiXJyuYqFoY+fXUchrnB6cOXKXN1f5t0PjQ8M7E7eijbUE+3/EsNTNqQMA1t
         hB7IO3WvcanD6Qmau0clJ25/xQ2kGJnQLCGi7rkZzgoV/QudZC7EU6I6Z8bI0DEanJNF
         U6Bwuj2vSZpDpJuYAMBZC0zU9i/QEzInrw2gMy6mhvWLc+IK0kc4qwLTXxxM53XlWH67
         /qvfBA7xdhwGK2mv/QL/9VcguBVViwTm8Z5PG90fdWrTfVhuZGgBP0R7HbZYEyE+ClQE
         KVMY0oUWWB+f5KREr3wthGI4yfKMZ4Hv5rglq4QmvaYZhO5H5B+QfIjkGJXyDcSrnleW
         u0vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743890; x=1798348690;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyklR217KGozISi4emA7sCKGEyRcVDOX3di0q3KNxlg=;
        b=EJ77TT6nGKJnkh490Mhsq+q8jvlGc64ZXKQd/djlapsEOK/SOSyusAQ/jBnfE/yyA2
         j/7sm5YtHoTAYbP5zymeWGg3ld131BhhHlKDGNwK8YUdNXLdkQoOtR8IXVGMMitfLM0b
         sxpZhIIT+X5TOkhJWkys2KfzMfZeT6goCr4TZIkSS9TeVCu55W/YxBxDEeV9WSRvGd/K
         uiMK7ts+2S51c5WrPdczfkj3klOZddRDEl0FMxM7UugV+1QQuV0pUjBXmVhxWHSHQsqC
         ke2FQ1kVInIKlFVffQjVFRMxB1VH8/9pge+BrFoeyWsLKdAggHN+lR4UVw3KEdZAz8iw
         OuPg==
X-Forwarded-Encrypted: i=1; AL+hErGuf1q/77UNE7l7jok09dlmDyZor5pTYWuuRccEV/8gp6vZGx5orpQ5eqQfdMJT1qbd1s+K@lists.linux.dev
X-Gm-Message-State: AB4q+uGe/2ZUSu78BsccHgwoBWXPZidF3XWQ8x2JxLbJ2Kv8WjNUR5PU
	LyA437CVkIKRxVCR125YKmvcE733B+9r6jyQjFtR5FBR0dMdslWHRjAD
X-Gm-Gg: AZFdTZdymKtz2E7Nj7CdgJjBfvlq9I2ioFLRmW8S5O/2ncxAQGgXXw9kKgYCA7L0gns
	DPoZhaFQn44p/a/dLHxlT80wL6TY6ku8EMCFSzqoC/DZU21ZkP+MMeUdZrpXrbTlCsbYbksgm3w
	PZjvXPK8JQEY9VW37VhvmxCE1xXYoO6EP117h03iKq9yIoV6bkh+QSLHu/hdmvie0T+IavbyjbT
	IStwfM+l1wdF39smeHDIgIuyqmgD8P1eC0d1ay/gxb93hBJ6uWb+AsrwFd3WDvyypQzBiV24lur
	Na2qbJ7+zPXnkDGDJTq2s+DPhE+37oAxTKwQ4O8ubFtKWM5oXhX3NiW6yR96K+QUIEp59WHbZmx
	wK0581aK2eOgLIrmgModoWNRDmaPPJjzYAHnpi7+9TOVtul6zI1sS2vSf9fQp0b0jFcxOtxraBU
	hLlc0Z2R87oKZ5Zp3qY/EOBWiHFtO6sC/rHq7k5hUBlMFHmOZN4n4ArbwR+FRG0NFNR9UI8lkYc
	NUmOsTdDEq/QxriwUxX4a0cLe48bnD7WWkVZTq9tWlA8sTGwXqEbXESDjE95DS9J7/eJ7MrYW9M
	UwkYRJ35UDb1bIMGGKCJ4Q7xEgxs7SKKMwZnc6odOGUOk2PO3GWgYrfudHGETHSCxOenyvq9p1O
	rlTttfGAx7cgtIdZPkOXir58R2xzGGck9mfOboM9rk8ED90sD/zZE
X-Received: by 2002:a05:622a:5c0f:b0:560:2dfc:148d with SMTP id d75a77b69052e-5606c44a398mr49093551cf.20.1797743890439;
        Sat, 19 Dec 2026 21:18:10 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm26188616d6.36.2026.12.19.21.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:18:09 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: map all extents if the first one has a single cluster
Date: Sun, 20 Dec 2026 00:18:04 -0500
Message-ID: <20261220051805.3370732-1-rich.varone271@gmail.com>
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
allocated size to see whether more extents follow. A highest_vcn of zero
with more than one cluster is accepted as before.

The problem was found by an AI assistant that looked for the cause of a
failed stress test. It also wrote the fix and this message.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Richard Varone <rich.varone271@gmail.com>
---
Tested in QEMU on x86_64 with KASAN and lockdep, 4 KiB clusters, with the
script below. ntfs3 makes the files in it, no image is edited. Two runs for
each kernel, with the same result:

                                  files that lost data
  ntfs-next 2b1076d09098          14 of 140
  ntfs-next with this patch        0 of 140
  v7.3.10                         14 of 140
  v7.3.10 with this patch          0 of 140

With the patch, extending these files and writing to their second cluster
work too. On ntfs-next the kernel log has no KASAN or lockdep report. It
builds without warnings with W=1.

Not tested: other cluster sizes, other architectures, compressed files and
xfstests. sparse was not run.

The script:

#!/bin/sh
# SPDX-License-Identifier: GPL-2.0
#
# ntfs: truncate() loses data if the first extent of a file has one cluster.
#
# ntfs3 makes 140 ordinary files. Each gets hard links until its MFT record is
# full, and then grows by one cluster at a time, in turn with the others. So
# the list of its clusters continues in another MFT record, and in some files
# the part in the first record covers a single cluster. ntfs then truncates all
# files to 2 clusters and 100 bytes, and after a new mount their contents are
# compared with what was written.
#
# Run it as root on a test machine. It needs the drivers ntfs and ntfs3 (with
# NTFS_FS=y, ntfs3 can only be a module), a free loop device, and mkntfs and
# ntfsinfo from ntfs-3g or ntfsprogs-plus. It only uses an image file in a new
# temporary folder and removes both at the end. It takes 1 to 2 minutes on a
# debug kernel.
#
# Exit status: 0 = no data lost, 1 = data lost or an error, 2 = cannot tell.

dir=$(mktemp -d) || exit 2
img=$dir/img mnt=$dir/mnt clu=4096 keep=$((2 * 4096 + 100))

cleanup() {
	umount "$mnt" 2> /dev/null
	rm -rf --one-file-system "$dir"
}
trap cleanup EXIT
trap 'exit 2' INT TERM
cannot_tell() { echo "CANNOT TELL: $*"; exit 2; }
up() { # -i: do not start the ntfs-3g helper
	mount -i -t "$1" -o loop "$img" "$mnt" &&
		grep -q " $mnt $1 rw" /proc/mounts || cannot_tell "no writable $1 mount"
}
down() { umount "$mnt" || cannot_tell "umount failed"; }

# differ <bytes>: the files that are not the first <bytes> written to them
differ() {
	for f in $files; do
		head -c "$1" "$dir/$f" | cmp -s - "$mnt/$f" || echo "$f"
	done
}
# count <files...>: how many; among <files...>: those of them with the shape
count() { echo $#; }
among() { for f; do case " $shape " in *" $f "*) echo "$f";; esac; done; }

for tool in mkntfs ntfsinfo cmp losetup; do
	command -v $tool > /dev/null || cannot_tell "$tool is missing"
done
mkdir "$mnt"
truncate -s 256M "$img"
mkntfs -F -Q -c $clu "$img" > "$dir/log" 2>&1 || cannot_tell "mkntfs failed"

# 1. ntfs3 makes the files
up ntfs3
files=
mkdir "$mnt/links"
for cluster in 0 1 2 3 4 5 6; do
	for links in 1 2 3 4 5 6 7; do
		for len in $(seq 12 2 50); do
			f=f$links-$len
			yes "$f, cluster $cluster" | head -c $clu > "$dir/block"
			cat "$dir/block" >> "$dir/$f"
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

# 2. which files have a first extent of one cluster, and a second one?
shape=$(for f in $files; do
	ntfsinfo -v -F "$f" "$img" 2> /dev/null | awk -v f="$f" '
		/^Dumping attribute/ { data = $3 == "$DATA" }
		data && /Lowest VCN/ { low = $3; if (low == 1) second = 1 }
		data && /Highest VCN/ && low == 0 && $3 == 0 { first = 1 }
		END { if (first && second) printf "%s ", f }'
done)
echo "files made by ntfs3: $(count $files)"
echo "files whose first extent has one cluster: $(count $shape)"
[ -n "$shape" ] || cannot_tell "no file has the shape"

# 3. ntfs reads them, truncates them after a new mount, and reads them again
up ntfs
bad=$(differ $((7 * clu)))
down
[ -z "$bad" ] || cannot_tell "wrong contents before truncate: $(count $bad) files"
up ntfs
errors=0
for f in $files; do
	truncate -s $keep "$mnt/$f" || errors=$((errors + 1))
done
down
up ntfs
bad=$(differ $keep)
down
hit=$(among $bad)
echo "truncate calls that failed: $errors"
echo "files with lost data, first extent of one cluster: $(count $hit)"
echo "files with lost data, all others: $(($(count $bad) - $(count $hit)))"
if [ -n "$bad" ] || [ $errors != 0 ]; then
	echo "FAIL"
	exit 1
fi
echo "PASS"

 fs/ntfs/runlist.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 2399f4b08532..5323fbf6f691 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1034,10 +1034,12 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
 				vol->cluster_size - 1) >>
 				vol->cluster_size_bits) - 1;
 		/*
-		 * A highest_vcn of zero means this is a single extent
-		 * attribute so simply terminate the runlist with LCN_ENOENT).
+		 * A highest_vcn of zero means that it is not set, or that this
+		 * extent has a single cluster.  More extents can follow in the
+		 * second case, and the allocated size tells.  Otherwise simply
+		 * terminate the runlist with LCN_ENOENT.
 		 */
-		if (deltaxcn) {
+		if (deltaxcn || (vcn == 1 && max_cluster > 0)) {
 			/*
 			 * If there is a difference between the highest_vcn and
 			 * the highest cluster, the runlist is either corrupt

base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
-- 
2.56.1

