Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856280;
	b=KBZgMeSuqGXiiwZv8lnpyWeN5AetD5zD7juaLzwQgaXbdWBGG4r5qQoaZKZbGODQgx//
	 0NcemK6H5ebCQmeFRD+p83BKeboE8rEyRv3VB6uPusSq0OMxuqEq5V9E4Nc1YXbmNWHKZ
	 2U5HHsHq/yeVMLg+vOQ4iVfppg7deCQ3xo2YinadaRKZ+KRCETDCm61pbTwA4EmdJ7o9I
	 defDZMOLGt+8JPaRwa0fH7x9LKWigvqoRPBBR2KcF3FZzGx3JU4bbiQQsA8VlvIQNOurh
	 dXTtXwIdG4sDY/SXoLkybjkm8+5AzRgCZWLGC9/6PrYdjlwZTpwr02M7jRFJzrcPWWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/kaMRFgee/7NN7msXZy/adE+Sj9J/l6Z/muLCbp1Hsw=;
	b=Xd54/9/A0H1d97kOyuNqlFvcGZ2pwN97d6Dwt72Cp8M48/yhtcMu57P/fyYOHG46h5FL
	 c9qysMZJRNYgUVPvnNUXvdM13k6deuVeEcIVZhOmeeVoryntH7mrEJtbL1RYYRZRtM6V2
	 EiFEIzJe1CRTGhJBrJXULxZW2zRYq5aaflSgndslucGqfHwo+t6S0/KEpLUYnwMJ2SJXi
	 /YJbTpfEatAw6jqFLs5qVLvF5f9sUZqIW4xkUj8HqODOOJVht0ovzQNW5uqoXDMLC7wxQ
	 Miqfl0ip16SU9Wwv1FApWatNwjMkBNYMq/Xq23Fp7D66a3nyG0AT/+DEYEUGFHvZd/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0PpdJQQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E153E606A31A;
	Mon, 21 Dec 2026 12:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0PpdJQQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9750F1F000D9;
	Mon, 21 Dec 2026 12:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856279;
	bh=/kaMRFgee/7NN7msXZy/adE+Sj9J/l6Z/muLCbp1Hsw=;
	h=From:To:Cc:Subject:Date;
	b=T0PpdJQQOaa0X4ZAcNJFXkJEuFCZU8y0DkCrdpfuIBZKaT2fSxvwLGX0MDtaHP0jN
	 cR6mJ9PN4K7eIgH1LvdDjOrhP38fT0hW3mNglsfwA//QnVH1Ml901rfa7OgkA26dFH
	 z9jYexVszmAdX5nft3ivb8h21pc5xNdSlVVO7Gm9B6fY39gF6iOjuFsHy+W59t4yUP
	 9bnURaGA3W7SDt2vsEPasJgCsEBCNGibs60uAZbfpbBjMmihtPKL7GCW/gr96WV5ly
	 JmWiGI7nZevhjKm0jchrB77nUrTppW1rGzfrijEpDIafoR40QGSHQGW9Woy5E5lrGI
	 k/dHSHm6wdmBA==
From: Namjae Jeon <linkinjeon@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] ntfs updates for 7.5-rc1
Date: Mon, 21 Dec 2026 21:30:39 +0900
Message-Id: <20261221123039.50363-1-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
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

Hi Linus,

Please pull the ntfs updates for 7.5-rc1.

/* Merge resolution for vfs-7.5-rc1.super */

diff --cc fs/ntfs/iomap.c
index a5da3525b852d,616a40a7925ab..5a1a51e1c795a
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@@ -728,4 -779,2 +779,3 @@@ static int __ntfs_write_iomap_begin(str
  	struct ntfs_inode *ni = NTFS_I(inode);
- 	struct ntfs_inode *mrec_ni;
 +	int err;
  

Thanks,
Namjae

The following changes since commit a30be8b2de97d6430a91246d7d72e36a3696c2fd:

  Merge tag 'docs-secbugs-7.4' of git://git.kernel.org/pub/scm/linux/kernel/git/docs/linux (2026-11-29 12:08:39 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/ntfs.git tags/ntfs-for-7.5-rc1

for you to fetch changes up to 2b1076d090983d56320f6054f2b6c2141997429a:

  ntfs: remove unused ntfs_pidx_to_cluster() (2026-12-18 22:36:07 +0900)

----------------------------------------------------------------
New features:

 - Add O_TMPFILE support for regular files.

Other changes:

 - Restore the documented defaults of fmask=0177 and dmask=0077 for
   files and directories without a stored Linux mode ($LXMOD).
   Mounts that need the previous behavior can specify umask=0.

 - Make $Extend and its direct children immutable regardless of the
   sys_immutable mount option.

 - Allow only the inode owner or callers with CAP_FOWNER to change
   system.* xattrs. Update POSIX write bits only when the NTFS
   read-only flag changes.

 - Fix POSIX ACL inheritance on file creation and reload ACLs for
   permission checks after inode eviction. Allow ACLs larger than
   PATH_MAX to be read back.

 - Fix races between file extension and writes through shared mappings.
   Write-protect the folio containing the old EOF and zero its newly
   exposed tail before increasing i_size.

 - Roll back the file size after a short write and zero the unwritten
   tail to prevent stale data from becoming visible. When shrinking a
   file, write the new sizes to disk before freeing clusters.

 - Fix the starting sector and length of synchronous attribute writes
   that begin partway through a folio. This prevents directory index
   corruption when index records are smaller than a folio.

 - Avoid recursive locking when a buffered write to a resident file
   reads from a mapping of the same file. Fix deadlocks when accessing
   named streams on directories.

 - Flush dirty attributes before unlink so that xattrs remain readable
   on open files. Clean up cached attribute inodes on creation failure
   and propagate attribute lookup and writeback errors to callers.

 - Check input and output bounds during LZNT1 decompression and stop
   on decoding errors. Fix reads of the last page of compressed files
   when the page size exceeds the compression unit size.

 - Validate update sequence arrays and compression units. Check that
   the root inode is a directory at mount time.

 - Fix spurious EIO errors on case-insensitive lookups of POSIX names
   that differ only in case. Continue searching for an exact match.

 - Add Baolin Liu as an NTFS reviewer.

----------------------------------------------------------------
Baolin Liu (7):
      MAINTAINERS: add Baolin Liu as an NTFS reviewer
      ntfs: initialize inherited ACLs after allocating the MFT record
      ntfs: read ACLs using their stored size
      ntfs: load uncached ACLs through get_inode_acl
      ntfs: flush internal attributes before unlinking a file
      ntfs: support O_TMPFILE
      ntfs: preserve cluster-free counts in attribute cleanup

Dandan Wu (3):
      ntfs: return zero after removing nonresident attributes
      ntfs: discard attribute inodes after failed initialization
      ntfs: use kvfree when ascending an index tree

Ernest Borowski (6):
      ntfs: write new sizes before freeing clusters when shrinking
      ntfs: zero the old end-of-file folio before a write extends the file
      ntfs: zero the old EOF folio in truncate, fallocate and stream writes
      ntfs: give new attribute extents the flags of their attribute
      ntfs: rename the extent inode slab cache
      ntfs: reject invalid compression units in attribute inodes

Forest Huang (1):
      ntfs: require ownership for system xattr changes

Hyunchul Lee (12):
      ntfs: fix false directory corruption on case-insensitive lookup of POSIX names
      ntfs: use kzalloc_flex() for FILE_NAME attributes
      ntfs: bound LZNT1 input to the bytes actually filled
      ntfs: skip remaining input when a compressed sub-block's output is full
      ntfs: validate phrase output before advancing
      ntfs: stop processing after a decompression failure
      ntfs: zero hole-filled pages above initialized_size
      ntfs: treat compression blocks beyond EOF as sparse
      ntfs: require the root inode to be a directory
      ntfs: preserve the runlist on insert range allocation failure
      ntfs: insert a hole directly into the runlist
      ntfs: preserve write bits when the read-only attribute is unchanged

Joas Antonio dos Santos (1):
      ntfs: reload the extent inode array after retaking extent_lock

Kyungjae Lee (3):
      fs/ntfs: restore secure default fmask/dmask
      ntfs: fix bio sector and length for unaligned synchronous attribute writes
      ntfs: remove unused ntfs_pidx_to_cluster()

Kyuwon Cho (1):
      ntfs: reject update sequence arrays that extend past the record

Namjae Jeon (7):
      ntfs: prevent modification of $Extend system metadata
      ntfs: avoid lock inversion when stream base is the containing directory
      ntfs: fix truncation of the attribute compression mask
      ntfs: fix truncation of flag masks in ntfs_new_attr_flags()
      ntfs: fix mrec_lock recursion in resident buffered writes
      ntfs: unmap the temporary MFT record before retrying extent lookup
      ntfs: use ERR_CAST() in ntfs_attr_readall()

Shawn Shao (2):
      ntfs: guard the final LZNT1 sub-block header read
      ntfs: avoid re-locking the parent for stream timestamps

Showta Ishizaki (1):
      ntfs: keep i_size of a directory equal to its index root

Xuewen Wang (10):
      ntfs: discard reparse attributes when creation fails
      ntfs: remove remaining attribute lists on creation failure
      ntfs: preserve timestamps when creating hard links
      ntfs: initialize packed EA size when creating hard links
      ntfs: write unlinked file attributes before dropping their cache
      ntfs: propagate mapping-pairs update errors from inode writeback
      ntfs: handle source record removal failure during attribute moves
      ntfs: preserve buffered fallback writeback errors
      ntfs: preserve attribute search context initialization errors
      ntfs: serialize export parent reconstruction

Zhan Xusheng (2):
      ntfs: trim the sizes after a short write
      ntfs: map a read past the end of the runlist as a hole

koraynilay (1):
      ntfs: fix negative timestamps corrupting stat output

 Documentation/filesystems/ntfs.rst |  15 ++
 MAINTAINERS                        |   2 +
 fs/ntfs/attrib.c                   | 478 +++++++++++++++++++++++++------------
 fs/ntfs/attrib.h                   |   5 +-
 fs/ntfs/attrlist.c                 |   5 +-
 fs/ntfs/compress.c                 |  56 +++--
 fs/ntfs/dir.c                      | 121 +++++-----
 fs/ntfs/ea.c                       |  54 +++--
 fs/ntfs/ea.h                       |   3 +-
 fs/ntfs/file.c                     | 392 +++++++++++++++++++++++-------
 fs/ntfs/index.c                    |  18 +-
 fs/ntfs/inode.c                    | 167 ++++++++-----
 fs/ntfs/inode.h                    |   5 +
 fs/ntfs/iomap.c                    | 150 ++++++++----
 fs/ntfs/iomap.h                    |   2 +-
 fs/ntfs/mft.c                      |  27 ++-
 fs/ntfs/mst.c                      |   4 +-
 fs/ntfs/named_stream.c             |  74 ++++--
 fs/ntfs/namei.c                    | 285 ++++++++++++++++++----
 fs/ntfs/ntfs.h                     |   7 -
 fs/ntfs/reparse.c                  |   7 +-
 fs/ntfs/runlist.c                  | 174 +++++---------
 fs/ntfs/runlist.h                  |   3 +-
 fs/ntfs/stream.h                   |   4 +-
 fs/ntfs/super.c                    |  23 +-
 fs/ntfs/time.h                     |   1 +
 fs/ntfs/wof.c                      |  10 +-
 27 files changed, 1430 insertions(+), 662 deletions(-)
