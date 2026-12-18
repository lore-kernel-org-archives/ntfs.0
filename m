Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565340;
	b=0qtFRnTksW+b49R1Q55HGx5gCW+ZxCT/idilHnLHTPfOU4/MLi1hMwqwYMJ3Qo9Qra9V
	 QWCLgYA0srXroXu5HNQ9F71G6Sk1hGf8G/VIt1h7Xbu+i2sOCGHyrYxxMH3QkssNqmmf9
	 LBlmJLYU79dMcviymNH1iuVTpVQsONYJ9GypIXd3rZFq4DVnruBPabGRqPGEDHIeJAOSG
	 GmmuT2dwC9O5la29Q3PhYUANAlQZVPYwTJgnTc/+c9MpceDANLWousmxdQu1ElZB4C1Id
	 uD7Oncfxp9OQJaQ9SCZMe33U7VHLDD8Jt2oBm4x3g0WF2TrgKqbbf6f/zHVu3yyXgwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eXS97jGmV9VUMOAdFbOV3vW5sIGKIAjtC5rrSmZAUCM=;
	b=4yr1Ld4m+743F0L7+BjLsinvxcgCNGvaCQHtj0+32ML/ij05n2/PfHjYidAh9fQy8T98
	 Opxtn9bOoBAvi8liV8YmyQ+JVhbL+8oQsNQ20atui+wNod2dSYKCDy1BEzMrP7qGUl4ll
	 7OAuv8g3vVWHIBGEWxWFp8vcOzelNnSjJX6q8zLytvyW70ivJAkvWkIV9ZgvGvR34rqfe
	 mu2EuDYLY8Awx50Jj0p8XmobfVxJMCIeck4JXtwwmzqwycUAC9kwqco5RavDaR3UgyrwM
	 pRaOaIEo5lbySC6bSTLEgFcHoPkxvzsG+gl9jhIxMvUrvIpdfAu0Fl2bjj3eorVrB3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSS0roRS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EC6606A32C
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 03:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSS0roRS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2BB01F000DC;
	Fri, 18 Dec 2026 03:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797565340;
	bh=eXS97jGmV9VUMOAdFbOV3vW5sIGKIAjtC5rrSmZAUCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RSS0roRStRgPItJGUD5lQCKxIfgGby5cS89L7tKoch1Uz4s6DuPesf3JtHZcRkm3I
	 aY0O+wObvHexUwtYjKVEzr00caGO24Ghcf18598QeLeOElpixaHHZA59ECF7fd1EKO
	 6XS41wqjUEmS+T8lFAJVQs6/SQ7p/yRfPy4ZHmF4og/P2qgL6XDh0zJBKIvXzv8E86
	 0tNylAKQwP5PLNTrX3TxLZEGr5+VXuFnynK7CwlZwawtMiqOZPtjVewBerLlpvBDwY
	 mCA7bapjQ+Fj2m0UaeMpzZmQe7jAQCX7+kQQvt2MuzCVFr2Saw7+jRKEml5TKxeC5B
	 aNnK5ERqT76XA==
Message-ID: <sashiko-outbox-276664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/6] ntfs: roll back the size update when the
 attribute lookup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218032125.2106955-2-zenghongling@kylinos.cn>
References: <20261218032125.2106955-1-zenghongling@kylinos.cn>
 <20261218032125.2106955-2-zenghongling@kylinos.cn>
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
Date: Fri, 18 Dec 2026 03:42:19 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ntfs: negative lend makes filemap_write_and_wait_range() a
  no-op in rollback
- [Medium] ntfs: unchecked writeback drain error and cached folios left
  past rollback
- [Medium] ntfs: i_size_write() called after unlocking mrec_lock during
  rollback
- [Medium] ntfs: rollback takeover check misses concurrent
  initialized_size updates
- [Low] ntfs: misleading folio-lock comment in
  ntfs_inode_rollback_enlarge()
--

commit 87ce509d4b92cc760f4fb412995a31566ae456f6
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: roll back the size update when the attribute lookup fails

This commit rolls back the size extension in ntfs_enlarge_attribute() when
the post-truncate ntfs_attr_lookup() fails.  Resident attributes are shrunk
in place, while non-resident attributes defer the rollback to
ntfs_inode_rollback_enlarge() after dropping mrec_lock.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..adb4a4d3850a8 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -4109,6 +4147,65 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(s=
truct inode *vi,
>  	return ret ? ret : written;
>  }
> =20
> +/* Undo the deferred size update like ntfs_write_rollback() does. */
> +static void ntfs_inode_rollback_enlarge(struct inode *vi,
> +		struct ntfs_inode *mrec_ni, s64 new_data_size,
> +		s64 old_data_size, s64 old_alloc_size)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(vi);
> +	bool stream =3D ntfs_inode_is_named_stream(ni);
> +	unsigned long flags;
> +	s64 current_data_size;
> +	int rollback_err =3D 0;
> +
> +	if (stream)
> +		truncate_setsize(vi, old_data_size);
> +	else if (NInoNonResident(ni)) {
> +		/*
> +		 * Internal attributes cannot drop their folios here, as that
> +		 * would take the folio locks under the base mft record lock.
> +		 * Drain what lies past the size to keep before taking the
> +		 * lock, so that the shrink below cannot free clusters an
> +		 * in-flight bio is still writing to.
> +		 */

[Severity: Low]
Is this comment (and the matching paragraph in the commit message) accurate
about internal-attribute lock ordering?

filemap_write_and_wait_range() immediately below already acquires
folio_lock() via writeback_get_folio() under the same caller-held
base_ni->mrec_lock.  There is no ABBA inversion with base_ni->mrec_lock for
non-resident internal attributes: ntfs_write_iomap_begin_non_resident()
locks ni->mrec_lock rather than base_ni->mrec_lock, and resident page-cache
readers are unreachable on internal attribute inodes because resident I/O
bypasses the page cache.

> +		filemap_write_and_wait_range(vi->i_mapping,
> +				max(old_data_size, old_alloc_size), -1);
> +	}

[Severity: High]
Does passing -1 as lend turn filemap_write_and_wait_range() into a no-op?

filemap_write_and_wait_range() takes a signed loff_t lend and returns 0
immediately when lend < lstart.  Since max(old_data_size, old_alloc_size) is
non-negative, lend =3D=3D -1 always skips both writeback and waiting (unlike
other NTFS callers such as ntfs_punch_hole(), which pass LLONG_MAX).

__ntfs_attr_truncate_vfs() then frees clusters beyond keep without touching
the page cache, so an in-flight bio can overwrite freed and reallocated
clusters, and dirty folios left past the truncated runlist will later fail
writeback with -ENOENT.

[Severity: Medium]
Should the return value of filemap_write_and_wait_range() be checked, and
should folios past keep be invalidated?

When filemap_fdatawrite_range() returns -EIO, filemap_write_and_wait_range()
skips __filemap_fdatawait_range() and returns without waiting on in-flight
writeback.  Proceeding to __ntfs_attr_truncate_vfs() on error frees clusters
while bios or dirty folios past keep are still active.

Even when the drain succeeds, clean uptodate folios past keep remain cached
in vi->i_mapping, so ntfs_read_metadata_folio() can serve stale data if the
attribute is later re-extended.

> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	current_data_size =3D ni->data_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	if (current_data_size =3D=3D new_data_size) {
> +		/* Free only what the write allocated. */
> +		s64 keep =3D max(old_data_size, old_alloc_size);
> +
> +		if (ni->allocated_size > keep)
> +			rollback_err =3D __ntfs_attr_truncate_vfs(ni, keep,
> +					keep);
> +		if (!rollback_err && ni->data_size !=3D old_data_size)
> +			rollback_err =3D ntfs_attr_set_data_size(ni,
> +					old_data_size);
> +	}

[Severity: Medium]
Can checking only current_data_size =3D=3D new_data_size miss a concurrent
write that advanced ni->initialized_size?

For an internal attribute without outer inode_lock(vi) serialization (such
as AT_ATTRIBUTE_LIST), a concurrent ntfs_inode_attr_pwrite() targeting
(old_data_size, new_data_size] can run during the unlocked window without
changing ni->data_size:

CPU0 (rollback)                   CPU1 (concurrent pwrite)
ntfs_inode_attr_pwrite()
  mutex_unlock(&ni->mrec_lock)
                                  ntfs_inode_attr_pwrite(pos2, count2)
                                    mutex_lock(&ni->mrec_lock)
                                    ni->initialized_size =3D pos2 + count2
                                    mutex_unlock(&ni->mrec_lock)
ntfs_inode_rollback_enlarge()
  mutex_lock(&ni->mrec_lock)
  current_data_size =3D=3D new_data_size
  __ntfs_attr_truncate_vfs(...)  <-- discards CPU1's data

If ni->allocated_size > keep, __ntfs_attr_truncate_vfs() silently truncates
away CPU1's committed data.  If ni->allocated_size <=3D keep (for example on
FILE_MFT's preallocated AT_ATTRIBUTE_LIST), ntfs_attr_set_data_size() fails
with -EINVAL because old_data_size < ni->initialized_size and spuriously
marks the volume with NVolSetErrors().  Checking ni->initialized_size
against old_init_size alongside current_data_size would close this window.

> +	mutex_unlock(&mrec_ni->mrec_lock);
> +	if (rollback_err) {
> +		/* The sizes may be inconsistent now. */
> +		read_lock_irqsave(&ni->size_lock, flags);
> +		current_data_size =3D ni->data_size;
> +		read_unlock_irqrestore(&ni->size_lock, flags);
> +		i_size_write(vi, current_data_size);
> +		NVolSetErrors(ni->vol);
> +		ntfs_error(vi->i_sb, "Failed to roll back the size update: %d",
> +				rollback_err);
> +	} else if (current_data_size !=3D new_data_size) {
> +		/* A concurrent write took over the extension. */
> +		i_size_write(vi, current_data_size);
> +	} else if (!stream) {
> +		/* No folio was dropped. */
> +		i_size_write(vi, old_data_size);
> +	}
> +}

[Severity: Medium]
Is it safe to call i_size_write() after releasing mrec_ni->mrec_lock?

Internal attribute callers do not hold inode_lock(vi), so unlocking
mrec_ni->mrec_lock first lets a concurrent writer resize ni and get its
vi->i_size overwritten with a stale value:

CPU0 (rollback)                   CPU1 (concurrent pwrite)
ntfs_inode_rollback_enlarge()
  ntfs_attr_set_data_size(old)
  mutex_unlock(&ni->mrec_lock)
                                  ntfs_enlarge_attribute()
                                    mutex_lock(&ni->mrec_lock)
                                    i_size_write(vi, newer_size)
                                    mutex_unlock(&ni->mrec_lock)
  i_size_write(vi, old_data_size)  <-- overwrites newer_size

Unsynchronized concurrent i_size_write() calls also corrupt
inode->i_size_seqcount on 32-bit SMP (causing i_size_read() to spin
forever), and a concurrent ntfs_inode_attr_pread() can observe the stale
larger i_size and read past freed clusters.  Moving the i_size_write()
updates and the error-path size read before mutex_unlock(&mrec_ni->mrec_loc=
k)
avoids all three races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218032125.2106=
955-1-zenghongling@kylinos.cn?part=3D1
