Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356550;
	b=IaRdpSQJWSgnP00y5P2RO/p4UhzzHO7NqUld5qfSAv/B37j2g9QHYJ5Ar4FWa/AA9o/S
	 s7iPJfFGCTYlOis3BXuDxAozMKBxWAJTuvsdNUsoKG66MWQuqL6pw8N4sZaTa2C8qSuLQ
	 y8kHsNXD3CvFtD64pvsCYK/htRp67DHnX4EoUvGIDEMdBbQfWeFOgbjx4vBTAtWnMVVU0
	 +ta24g2MFcqDrt8Oq3Brr5TziKhqTdnvNuOsVVEsz923t9leMns4y+Ffub/C4BafuIfg/
	 2bAVoia8nx23KZ/Ng/QdR0S+eJD6Gebbnjf+liflGA5TYYCkbMF985XPR7u5eQBGQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O509MKzUZJi1KPVIG1saqF7zvFf2PHkQGRCkdHSQWGk=;
	b=D7A5W9AqTaEupBq+Xr6gRqV3Oa7DKCLd2fHMqYE4hwol4GwlMhmu1SuD+mIjYUGpGRsq
	 IFKGSWF8+esejk+aweET8Z18H+Eo48WqO2RxVW/8ShgOKpqtVYB86Zkw5R6fRqN3twzP+
	 ZPBsZ790yVRslhNmf4uvbmPRFpIuep+Kp9cRQ2DIZtNT2kehEIwUX/CJsMRNE9m+XY6w3
	 enjkFgo3THTR18RZpab59J0EIIGa3WeJwA/EkR5VLhraeuemJWaXhRvYAsrMoxscsr3KR
	 lLGCGH00efKQ2+vJeE//c/PFlB7FDoPQdX3iyXeMCEailubXa56R+7kBK8wOENunA7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMWgOVcW;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6030606A32D
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 03:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6030606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMWgOVcW
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8ddcf080ac9so272725b3a.2
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 19:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356549; x=1796961349; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O509MKzUZJi1KPVIG1saqF7zvFf2PHkQGRCkdHSQWGk=;
        b=RMWgOVcWvqm5lRzXzryVqMlmU2520aCiMm0tb+exK8erZWpDAh4j3iAYDSnSpP4onx
         OmageYg5osrNJdDYq6VtsLMyqCwxPj6JVbbG8C3J/85NhpS3UBRdD8an6WABBXvvzCyX
         0cG49R3gWwKqkCyrMfxYro0ekynz/Wo0M03hXC40PzZJLeraJfKQGkbQXVYKK7oKW6PF
         uD8QzudIEGvw6eK7ambTGP2rfm1htagDa3taWdcrbEKBm8GliVwGLAL9B9Ib//YdLADk
         iWR2NF1HOQYZDaOyeeodWBRJS8sb75D804UYdnFX5JeqskscC9h6xiEot23Y1DHDaRLq
         foug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356549; x=1796961349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O509MKzUZJi1KPVIG1saqF7zvFf2PHkQGRCkdHSQWGk=;
        b=NUaUhUWu+rSJGHmxlv0H/tor8XDWX9DGNhWYJiSf7hGuluRxBZ4dug94mJQWGtzws3
         qCC1rkZhx5YuB2jPRm9sFfq5jtC4+LrxZP1OXttt6+ZXqPoKzZxQq7SF1noES9HZ/lFj
         MP/PrcH1C/qEqFRjbL4w13Tlkp/ZsVEBeumc1ow/s1oikXZYeVFbdvne+NTQ2t1oArfM
         PdrRiTcy6QTABS5YMi6lwhL1tZbO4rPIWO+tzRL/EA9VH28sHlShnTtHM3O48DvaxG25
         DclAINP1ZSRQZPnKvYEaBYmXgHGhxy0sdTBfQvVIg8He1hc9v65LloesGeAQytqNjeNr
         dewg==
X-Forwarded-Encrypted: i=1; AL+hErEFB+bwKPzye6K7Heiq19msDvw8Dtamn8aFnQy1W/2i1tZxh9QPbByz0Eq+eV6sbWu8t8I7@lists.linux.dev
X-Gm-Message-State: APuU4Z/3h/sJgc/fGGewsRgGv4S8fzFwIVvyPCI/XjtJ3UQvssD/r7o4
	SHw39nMV0uNX0MVA/QZhioqBcL+Bcpr3xosmpMh1lATYqoykurk/IsRr
X-Gm-Gg: AZFdTZeL1aJEoXErB1X6bQjhF58ng9oJw5EdY3/CQVTfn8l3BzcUJNbvjiLXomRjjjF
	CpWc6eHQXZ9RIi4T75mFJHD7FnKKasJ15tpozutXxiE+WB+0NTGyQ6fdKXWsed1IB0+b8iqZHNC
	UsKmE+W6c68Ix8ZCMs5fTXDNK/XMEVsm4o+Hg+I7mi+eaYBT86Hsvpa2H6m1g0ezam28lKSvNna
	NuHMiFlPE3xsTHiU4nMGbm2pz8vCyoSPY35ey2NdVe5hTpEuwiMhHTL7VthT4EMlyVPs448QEz2
	MO1nojkuB96i9BF1knTI3OyWSnzMgr+E0IgMCSfFOaYAfqIMsa9uWn5CGsbdT0tX4RtDDsfL63A
	JEzKh/AaQQmGTlwO0bBYz11zxPBiR1dtaHthGGvALHUrOf4uvQTapuWxgM/vbeopKqV8x19JZIs
	lCu5YxcKMXFTpjSCNS84uCKYWUQx+hzv3dPgwY+ebf/A6Fzyxo6R20hWDfS9PPNontJtWEoMDUs
	7Yj6n3ou1bAI7EfiUQEEhbdS4pokfCZmQbA/F1B18xwBt6ClZHkI3ckmW6ynqq91Y+PM/kHbt83
	rnf7aJWshH4uxHPKRdiOVdB8pHK60BywWFkzrwIVgfDOIg==
X-Received: by 2002:a17:90b:1642:b0:3b4:1a5f:8664 with SMTP id 98e67ed59e1d1-3b5e06913demr646253a91.65.1796356549024;
        Thu, 03 Dec 2026 19:55:49 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc7157dsm1598648a91.15.2026.12.03.19.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:55:48 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v3] ntfs: zero up to a page that a shared mapping makes writable
Date: Fri,  4 Dec 2026 11:55:43 +0800
Message-ID: <20261204035543.2835520-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A page fault that makes a page of a shared mapping writable moves the
initialized size to the end of that page.  If the page starts past the
initialized size, nothing zeroes the range in between, and the
allocated tail of the cluster holding the old initialized size becomes
readable with whatever the disk held before.  This needs clusters larger
than a page.

For example, with 64K clusters, write 4K to a new file, map it 4M
MAP_SHARED, grow it to 4M with ftruncate() and store 8 bytes at 2M
through the mapping.  After msync() and a remount, [4K, 64K) reads back
the old contents of the cluster.

Zero the gap with ntfs_extend_initialized_size() before the fault takes
the invalidate lock, as a write past the initialized size does, and
write the zeroes back before the initialized size covers them, or an
O_DIRECT read that has already flushed the page cache reads the gap
from disk.  A truncate can shrink the file between the fault and the
zeroing, so have ntfs_extend_initialized_size() check the file size
under that lock, or the initialized size ends up past the end of the
file.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v3:
- Write the zeroes back before the initialized size covers them; a
  direct read that flushed the page cache before the zeroing read the
  gap from disk (Namjae).
- Fail the fault on a shut-down volume before zeroing (Sashiko).
- Not changed: truncate_pagecache_range() in
  __ntfs_extend_initialized_size() drops the faulting folio, so the
  fault is retried once (Sashiko).  The retry reads the page again and
  finds the initialized size at the page, so it does not extend again.
- Not changed either: a direct read of the faulting page itself can
  still see disk contents, as iomap_page_mkwrite() moves the
  initialized size to the end of the page in ->iomap_begin() before it
  dirties the folio.  This is the same without the patch.
- Baolin's Reviewed-by on v2 is dropped, as the code changed.

v2: https://lore.kernel.org/all/20261201125126.1651071-1-zhanxusheng1024@gmail.com/
v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next 660cb7022966 with 64K clusters, all free
space filled with a known pattern first.  Bytes of old data read:

                                            ntfs-next  v3
  the example above, [0, 64K) after remount  61440      0
  direct read of [4K, 64K) racing the store  61440      0
  direct read of [2M, 2M + 4K) racing it     4096       4096

The races use a test-only 300ms sleep in ->iomap_begin() of the direct
read, 3 runs each; v2 reads the same 61440 bytes as ntfs-next from
[4K, 64K).  With 4K clusters the example reads 0 in both.  The
truncate race of v2 still leaves 65536 for both sizes.  mmap, fsx
(buffered and O_DIRECT), insert/collapse range, aio, partial O_DIRECT
and the short write cases give the same results with and without the
patch.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 17 +++++++++++++++++
 fs/ntfs/inode.c | 19 +++++++++++++++++--
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 31ff35176e05..1289fc9a18e2 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1177,6 +1177,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos;
 	int err;
 	vm_fault_t ret;
 
@@ -1195,6 +1196,22 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 		file_update_time(vmf->vma->vm_file);
 	}
 
+	/*
+	 * Making the page writable moves the initialized size up to its end.
+	 * If the page starts past the initialized size, zero what lies between
+	 * first, as a write there would, or the tail of the last initialized
+	 * cluster becomes readable with whatever the disk held.
+	 */
+	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+	if (NInoNonResident(NTFS_I(inode)) &&
+	    pos > NTFS_I(inode)->initialized_size) {
+		err = -EIO;
+		if (!NVolShutdown(NTFS_I(inode)->vol))
+			err = ntfs_extend_initialized_size(inode, pos, pos);
+		if (err)
+			goto out_error;
+	}
+
 	/*
 	 * Serialize against truncate/fallocate which hold the lock
 	 * exclusively while invalidating pagecache and changing extents.
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310f..209f340f6dfb 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2634,6 +2634,16 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 					       &ntfs_iomap_folio_ops, NULL);
 			if (err)
 				goto out;
+			/*
+			 * A direct read that has already flushed the page cache
+			 * would read the gap from disk once the initialized size
+			 * covers it: write the zeroes back first.
+			 */
+			err = filemap_write_and_wait_range(vi->i_mapping,
+							   old_init_size,
+							   offset - 1);
+			if (err)
+				goto out;
 		}
 	}
 
@@ -2647,10 +2657,15 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 				 const loff_t new_size)
 {
-	int err;
+	int err = 0;
 
 	filemap_invalidate_lock(vi->i_mapping);
-	err = __ntfs_extend_initialized_size(vi, offset, new_size);
+	/*
+	 * A page fault or mmap() looks at the file size without the lock, so
+	 * a truncate may have shrunk the file since: don't initialize past it.
+	 */
+	if (new_size <= i_size_read(vi))
+		err = __ntfs_extend_initialized_size(vi, offset, new_size);
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }

base-commit: 660cb70229665c241b4ea5537491d7cd01c25ad8
-- 
2.43.0

