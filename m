Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240941;
	b=bDxpFiaiIU35W72Znj2gLe8M4tRC+s2W8460d8vilWDk64QvNReMdL9PlCYQTk6xnmXo
	 eS1ZA9Rr5pHPZO1h3jreZLS8WY2U5BuHpMMAO0tfLP16RLuhMpTPpyj8ve+3LncxzeCCo
	 yXRP+WUDlcsfdqGtzhYh6ir+DSieSfANAhqnGHXZjM6yXPudw3mSwqNHuGIGnu3Z9ixbs
	 MLEIshZmrEtvhPD9LiyNzcgOTu60/P5R94lF4wAiL94vHOsuvaKHsunXLR0CXjj40uR29
	 UBy9+Dr1ND6JEMud5wWyUOrYqDt6YvrtAs4D/gVq/tJ+jLZ0O2Dfy8FgmTk4noxSsXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XMk/FTHnOsE4wQM6GjbUFdLA/PHtKf24k2Fcbb9z+oo=;
	b=LMVl12qTnbJK2VIqP1j8OU0eyV1Dpdsf7LSP3wqxgjaJVmPi9+IYNWig09zLynZOjoTz
	 k7d7uV1v+kP+rCbfCEfawMGYBzI20U18oQBvJLkO6hbkOzCuWsXfOmeXw2moGOZQnTjR5
	 lji0ZFzCwqHaZ14Z5urWY/9U0nVm5/Xh/OlRbaqnVM4QbcC7198XUB2FOwdlAQOUnQgSf
	 ZNHTKLLZqPou8B/Tdus1PQntfahRn8GNuKDLgldyjqA5KCX4De4WgvatN3jo7j2CmVi+s
	 gkT1rV4yFdtcrBRBw7xb7ZqpO8ATDpdPGMvRtSvW/lUh8fHv+3thUnf+DxHTMZKMsng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba9XnWgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5890B606A32C
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 09:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba9XnWgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0F341F01569;
	Mon, 14 Dec 2026 09:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240941;
	bh=XMk/FTHnOsE4wQM6GjbUFdLA/PHtKf24k2Fcbb9z+oo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ba9XnWgmxp+JDd2xwWlUbT8k5Cn5+qXr8PZsRypE/CUPJ6Tnt9hN01S3s6gv/tVZU
	 oyuNUwZYsaaCI6pisX7lgKLmcwA3Z+FpUxYpfu/wUnA0dm5niwSiruF70XTsKKcKjv
	 h0l9kRoxnIhKLPhjs3sN4CJcHRwifFBI926NKcGyjo2DIWv2pay6aLaQ13biq/ElSK
	 +LSvKgelFo6bk6c2eXR7hQVeNApk6cQrT6+HsNzc7WKrPw1rF+nU+aDnrgnK/VF/1r
	 GIOwQN7chVKrgyCu1qYTyFkre7SRBaeSqsCrdgGyEYiaLIwmeIusSeJFeAuivED/oD
	 QATmqCD7gSzUw==
Message-ID: <sashiko-outbox-268190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] ntfs: enable large folios for ordinary files
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261214072818.1026045-10-baolin.liu@linux.dev>
References: <20261214072818.1026045-1-baolin.liu@linux.dev>
 <20261214072818.1026045-10-baolin.liu@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 09:35:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: truncate_pagecache() keeps pinned dirty large folios in
  fallocate
- [Low] ntfs: ntfs_set_vfs_operations() omits NInoExtendSys() metadata
  exclusion
--

commit 7837f313d582a66614fd0de6687537fc96376750
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: enable large folios for ordinary files

This commit enables large page-cache folios on ordinary regular NTFS files =
by
calling mapping_set_large_folios() in ntfs_set_vfs_operations(), and docume=
nts
the behavior in Documentation/filesystems/ntfs.rst.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..1dacc1eac4f15 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -708,6 +710,14 @@ void ntfs_set_vfs_operations(struct inode *inode, mo=
de_t mode, dev_t dev)
>  		else
>  			inode->i_mapping->a_ops =3D &ntfs_aops;
>  	}
> +
> +	/* Enable large folios only for ordinary, uncompressed data streams. */
> +	if (S_ISREG(mode) && ni->type =3D=3D AT_DATA && !ni->name_len &&
> +	    !NInoAttr(ni) && ni->mft_no >=3D FILE_first_user &&
> +	    !(ni->flags & FILE_ATTR_SYSTEM) && !NInoMstProtected(ni) &&
> +	    !NInoCompressed(ni) && !NInoWofCompressed(ni) &&
> +	    !NInoEncrypted(ni))

[Severity: Low]
Should this check also exclude NInoExtendSys(ni)?

Children of $Extend have mft_no >=3D FILE_first_user and are marked via
NInoSetExtendSys(ni) in ntfs_read_locked_inode() before calling
ntfs_set_vfs_operations().  Without !NInoExtendSys(ni), a regular $Extend
metadata file lacking FILE_ATTR_SYSTEM gets large folios enabled.

> +		mapping_set_large_folios(inode->i_mapping);

[Severity: High]
Can enabling large folios cause silent data corruption in fallocate when a
large folio straddles offset_down?

ntfs_punch_hole(), ntfs_collapse_range() and ntfs_insert_range() flush the
range and call truncate_pagecache(vi, offset_down), which cannot report
eviction failure.  With order-0 folios, a folio could not straddle the
aligned offset_down; with large folios it can.

Holding inode_lock(), inode_dio_wait() and filemap_invalidate_lock() does
not stop an existing GUP write-pin holder (for example, an O_DIRECT read
from another file into a shared writable mmap of the NTFS file) from
dirtying a straddling folio F:

CPU0 (fallocate)                    CPU1 (GUP write-pin holder)
ntfs_punch_hole()
  filemap_write_and_wait_range(...)
                                    folio_mark_dirty(F)
  truncate_pagecache(vi, offset_down)
    truncate_inode_partial_folio(F)
      folio_zero_range(F, ...)
      folio_split_or_unmap(F, ...)  <-- fails due to GUP pin
  punch extents in runlist          <-- dirty F stays cached with zeros

Because F is dirty and pinned, truncate_inode_partial_folio() zeroes
[offset_down, folio_next_pos) in place, fails to split F, and leaves F
cached.  Subsequent reads of intact unpunched or shifted data return zeros,
and later writeback overwrites those on-disk extents with zeros.

Using invalidate_inode_pages2_range() and failing before changing extents
if invalidation returns an error would avoid this, as in commit
a38c5aadc06a ("xfs: don't change the block map under a dirty folio").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072818.1026=
045-1-baolin.liu@linux.dev?part=3D9
