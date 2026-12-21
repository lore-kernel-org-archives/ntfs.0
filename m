Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843008;
	b=pFzb4Dz4st73vGvAjufBkCigxGmLs8SrHwGM0y0RaK7dbOd+aBQ89qQ76ETosO0A1kD9
	 wCKEhq8cNfovLr7+DU1fqlPmdcfUrd/I7ExZgCbG7Q8VKPQrNuYdEURePf3+Ppa6OR0Ce
	 qWvg2kWbvlEUCrReBH6o4zd7wroL2gYIUGkVVsTcysPJsn4Wqcev7oXHChlJaY53Cvsv+
	 W15vACyy/uQWPoTmbqGbG+xIlCLCLkcOaY60AgKk9E5jff9ov21cMyrGtStkUro3/EtHc
	 ulG1QS6eV0r4OOga3sSa0P7cRKRJLod3RgLZDn/k9tXK3+Z6khxTmhx5JCG+IXcp2ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ofkR33+63K9raLB/Ba8qH/2i1+xzavzoaPgBX1KWcSc=;
	b=I2i3BJ/pZulOBdwHVJYGZPW88jsS/oSQGHgWEgVjpLVUxP081GLCi0jWOBZu9QYw5KQ1
	 v7YlCTy82Jtcxw2PPZvD3QnPJGI87lOnDZn0TM52tP/DBRCTurHe4CJSALiXIbwmnobnG
	 THh9lk1Et+7lE8RlhGJv3vBVeuF0UmpVRD6MxInjRWl7Jo65iBTM9cFk327jlZK0HiIwO
	 lzWdk9KSz4s7UbXB3dozoG4Q5bLQvpVtVFZj8CUpXnowHs6m0HKWEZaaN+zHIuQUwZZ8A
	 nfDAxpEbFbe+r7+5nwI/UjiAaeVPhBAvTAdXa8EHExp0SswiKtC/9NfEvFIlAw0R9uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViKNwBPT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765DB606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViKNwBPT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409811F000D9;
	Mon, 21 Dec 2026 08:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843008;
	bh=ofkR33+63K9raLB/Ba8qH/2i1+xzavzoaPgBX1KWcSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ViKNwBPT7NTYZMHaVyiQO8IbILStjEiN585Hr8ch+z+6yu4tAWzt0dwz3aJLaLjs6
	 5KpXp0UA+ThuZItNv+UkAnCCLsww33eTzfmz5yR8UgSv/IOgXcxXFaAZldPmYIjRMo
	 C97t1PiIRatVPqVngjuAp20uKU5/lnEscNjXjL/wiLI25IGn4QnkbFx12EasuSlCoL
	 U+flLQwC0Q0pQmtl3Gj8GvRp4C2HJP+VWNsY2l0sJMPaY5SVyiMy8jpX4sDH5x98Cm
	 vhCuBC/L84mN3BBA80HAaAcHhHKMai76EnV+xwUQ2gkhHgAuWgiqB5dJaMy7N4dGwL
	 +n/gKUAbO2STA==
Message-ID: <sashiko-outbox-281269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 1/6] ntfs: roll back the size update when the
 attribute lookup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221083243.603671-2-zenghongling@kylinos.cn>
References: <20261221083243.603671-1-zenghongling@kylinos.cn>
 <20261221083243.603671-2-zenghongling@kylinos.cn>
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
Date: Mon, 21 Dec 2026 08:50:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: rollback aborts on dirty stream folios and desyncs
  i_size
- [Medium] ntfs: internal attr rollback frees clusters with stale folios
- [Medium] ntfs: rollback races with cached wpc->iomap writeback past
  keep
--

commit 8ea246496581ab0f07eb3bb4537caeea9b5156d0
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: roll back the size update when the attribute lookup fails

This commit rolls back the attribute truncation in ntfs_enlarge_attribute()
when the subsequent attribute lookup fails, shrinking resident attributes
inline and deferring non-resident rollback to ntfs_inode_rollback_enlarge()
after mrec_lock is released.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index e2618ef8426a6..da812dd0c88a3 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -4117,6 +4155,67 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(s=
truct inode *vi,
>  	return ret ? ret : written;
>  }
> =20
> +/* Undo the deferred size update like ntfs_write_rollback() does. */
> +static void ntfs_inode_rollback_enlarge(struct inode *vi,
> +		struct ntfs_inode *mrec_ni, s64 new_data_size,
> +		s64 old_data_size, s64 old_init_size, s64 old_alloc_size)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(vi);
> +	bool stream =3D ntfs_inode_is_named_stream(ni);
> +	s64 keep =3D max(old_data_size, old_alloc_size);
> +	unsigned long flags;
> +	s64 current_data_size, current_init_size;
> +	int rollback_err =3D 0;
> +
> +	if (stream) {
> +		truncate_setsize(vi, old_data_size);
> +	} else if (NInoNonResident(ni)) {
> +		if (filemap_write_and_wait_range(vi->i_mapping, keep, LLONG_MAX))
> +			return;
> +	}
> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	if (filemap_range_has_writeback(vi->i_mapping, keep, LLONG_MAX)) {
> +		mutex_unlock(&mrec_ni->mrec_lock);
> +		return;
> +	}

[Severity: Medium]
Can a dirty partial folio abort rollback for a named stream and leave
vi->i_size desynchronized from ni->data_size?

For a named stream, truncate_setsize(vi, old_data_size) lowers vi->i_size
and zeroes the tail of any partial folio straddling old_data_size, but
leaves that folio in the page cache with its dirty bit set.
filemap_range_has_writeback() then scans from keep >> PAGE_SHIFT and returns
true whenever keep is not page-aligned and falls inside a dirty partial
folio.

When a non-empty resident named stream is converted to non-resident,
old_alloc_size is snapshotted as 0 so keep equals old_data_size (<
PAGE_SIZE), while __ntfs_attr_make_non_resident() marks folio 0 dirty
because sync is false for named streams.  The early return then leaks the
newly allocated clusters and leaves vi->i_size at old_data_size while
ni->data_size and the on-disk MFT record stay at new_data_size, breaking
later ntfs_setattr_size() direction checks.

Gating the filemap_range_has_writeback() check on !stream (or restoring
vi->i_size before returning) would avoid this.

[Severity: Medium]
Does checking only [keep, LLONG_MAX] still allow background writeback to
write to clusters freed by the rollback?

ntfs_writeback_range() caches the contiguous extent up to allocated_size in
wpc->iomap without a validity check, so __ntfs_write_iomap_begin() is not
called again while offsets stay inside that cached range.  If a WB_SYNC_NONE
writeback pass maps a dirty folio below keep before rollback runs, the flush
and check on [keep, LLONG_MAX] will not see it:

CPU0 (rollback)                 CPU1 (WB_SYNC_NONE writeback)
ntfs_inode_attr_pwrite()
  expand [0, 8192), cluster 1
  ntfs_attr_lookup() fails
  mutex_unlock(&mrec_lock)
                                writeback_iter()
                                  lock folio 0 (< keep)
                                  ntfs_writeback_range()
                                    cache wpc->iomap [0, 8192)
                                  unlock folio 0
                                  writeback_get_folio() pauses
ntfs_inode_rollback_enlarge()
  flush/check [4096, LLONG_MAX]
  __ntfs_attr_truncate_vfs()
    free cluster 1
  mutex_unlock(&mrec_lock)
(cluster 1 reallocated; attr
 re-extended, folio 1 dirtied)
                                  pick up dirty folio 1
                                  ntfs_writeback_range()
                                    hits stale wpc->iomap
                                    write to cluster 1  <-- corrupts data

When CPU1 resumes, writeback_get_folio() rescans PAGECACHE_TAG_DIRTY, picks
up the newly dirtied folio 1, and submits it through the stale wpc->iomap to
cluster 1, corrupting the unrelated file that reallocated it and losing the
write to the attribute's real clusters.

> +	read_lock_irqsave(&ni->size_lock, flags);
> +	current_data_size =3D ni->data_size;
> +	current_init_size =3D ni->initialized_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	if (current_data_size =3D=3D new_data_size &&
> +	    current_init_size =3D=3D old_init_size) {
> +		/* Free only what the write allocated. */
> +		if (ni->allocated_size > keep)
> +			rollback_err =3D __ntfs_attr_truncate_vfs(ni, keep,
> +					keep);
> +		if (!rollback_err && ni->data_size !=3D old_data_size)
> +			rollback_err =3D ntfs_attr_set_data_size(ni,
> +					old_data_size);
> +	}

[Severity: Medium]
Does __ntfs_attr_truncate_vfs() leave stale uptodate folios in vi->i_mapping
for internal attributes?

For a non-stream internal attribute, filemap_write_and_wait_range() only
flushes dirty folios at or beyond keep and leaves them cached as clean
uptodate folios (and a concurrent reader such as getxattr() on AT_EA can
also populate clean uptodate folios while mrec_lock is dropped and vi->i_si=
ze
is still new_data_size).  __ntfs_attr_truncate_vfs() passes
pagecache_truncated =3D true to ntfs_non_resident_attr_shrink(), skipping
truncate_inode_pages() while freeing the backing clusters and truncating
ni->runlist.

When the attribute later grows onto newly allocated clusters,
ntfs_read_metadata_folio() returns those stale uptodate folios from the page
cache instead of reading disk, corrupting internal metadata on subsequent
reads or sub-page updates.  If keep is 0 and the shrink converts the
attribute back to resident, __ntfs_attr_make_non_resident() will also skip
copying the resident value while folio 0 remains uptodate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221083243.6036=
71-1-zenghongling@kylinos.cn?part=3D1
