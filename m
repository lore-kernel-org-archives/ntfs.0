Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920945;
	b=tMhtGwOEAMBtRNj+tCCiKTTKVDy+harMGtIYj8sx3jzAeTrz9RkBmyuKf1KxzTUu6EV0
	 xZFrmU+LjiLelK3NDs/8fcfeU4S7Ws+pLPauMehnLQdNg1xp0orozHqDTOGZz4MVcDrpN
	 Jf/+HN2XezI1/n+bv/NIEC+DNha47b/4UAcWfOP87nWuFDqp5Tf9yAZXgAmbPFl8TzIzX
	 t0EwK/KEw4Zbhh9k8YZS4cIsNxfLXEmbvfvT3aeYEWbvZiPDcOmbbFss0QvN1o1C3jP57
	 o6FdXLv1N8Safn4hHljMaqkkrlZxYmuu1mh72y9dPkpupW1W9hxBiTCrXAhoCkqLPTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CBKO9VoO+ow95BkjAUy8Gnqz89F8aZplpmZmWS8y4WU=;
	b=4EK/I4XtDbz1FmX9mLFLO4IYkrbXJQc850+IF5OHklP4uJu/JRcAikylKe4JXuWSL8J+
	 KV06wR8sZTh9ysq4cbqFqTJSpMCgKi/4193xpChuIFNogbSAtGRi28qw590nlFs2sQs7Z
	 6l2/LlJKPFsKHJg2YXUlRJwir+8cAZ7y8IleTNelT5hLQDz2t2iAFjcnF1Odmzp3qMEjH
	 riz1zYrqK0eM81qAYop0JtJ1o8Ix1g34vd80Q5nT51XErsiAF+XiioRpbwe9sMARjBL8U
	 CwRuiBDPA2R/313lRPQaIrHjXtTzpPrAIMntS93Irf4keBHVDMUkLxoHJFObbN90sSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ht2Mrlm5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C8B606A339
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 06:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ht2Mrlm5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9F41F000DD;
	Tue, 22 Dec 2026 06:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797920945;
	bh=CBKO9VoO+ow95BkjAUy8Gnqz89F8aZplpmZmWS8y4WU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ht2Mrlm5WvBue5Pc1kn/w93nG/CfBq6HDyY9srOSV27ZSsdgk1+ZlznUdJY67ifWu
	 pyXp5EQ3Wvy83yeucSWUD4cB5aDNRd45zxDP5W1rvc8/tkpFJ8etK1OndWSQEwtGGB
	 EzNropaFXbQAF/3EY78a/CYOTmIFAENKSE6PxipAJQaYLefk89eu3eEqtItTbO717k
	 8vVGFIzJioJ5PtqjWA4FzE2Um8p5STp0FbhEw4zJoMQLlN9Z8yimcn9vc85RfBYX4Q
	 hbnvLTjcIPt6cgeYKmzuflUJo9OeAeL7tnJbLkfeZhuelm5PaMOP5iAu1CWUk/prgY
	 Mou+iB6kBAehg==
Message-ID: <sashiko-outbox-283858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 1/6] ntfs: roll back the size update when the
 attribute lookup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222060504.1385651-2-zenghongling@kylinos.cn>
References: <20261222060504.1385651-1-zenghongling@kylinos.cn>
 <20261222060504.1385651-2-zenghongling@kylinos.cn>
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
Date: Tue, 22 Dec 2026 06:29:04 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ntfs: deferred rollback aborts on dirty partial named-stream
  folios
- [Medium] ntfs: LLONG_MAX in truncate_inode_pages_range() overflows
  32-bit pgoff_t
- [Medium] ntfs: concurrent reader repopulates clean folios before
  rollback frees clusters
- [Medium] ntfs: rollback races with cached wpc->iomap writeback past
  keep
- [Medium] ntfs: unlocked pagecache truncation in
  ntfs_inode_rollback_enlarge()
- [Low] ntfs: redundant IRQ-disabling size_lock on
  ntfs_enlarge_attribute() fast path
--

commit 95309feff9bfe582cac4349ea151d22d6c57c0b1
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: roll back the size update when the attribute lookup fails

This commit rolls back the attribute expansion in ntfs_enlarge_attribute()
when the follow-up ntfs_attr_lookup() fails, shrinking resident attributes
in place and deferring non-resident rollbacks to
ntfs_inode_rollback_enlarge() after dropping mrec_lock.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index e2618ef8426a6..6fb61141cab34 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -3862,12 +3862,20 @@ s64 ntfs_inode_attr_pread(struct inode *vi, s64 p=
os, s64 count, u8 *buf)
>  }
> =20
>  static inline int ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 =
count,
> -					 struct ntfs_attr_search_ctx *ctx)
> +					 struct ntfs_attr_search_ctx *ctx,
> +					 bool *deferred_rollback)
>  {
>  	struct ntfs_inode *ni =3D NTFS_I(vi);
>  	struct super_block *sb =3D vi->i_sb;
> +	unsigned long flags;
> +	s64 old_data_size;
>  	int ret;
> =20
> +	/* Snapshot the rollback target under size_lock. */
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	old_data_size =3D ni->data_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +
>  	if (pos + count <=3D ni->initialized_size)
>  		return 0;

[Severity: Low]
Does ntfs_enlarge_attribute() need to disable local interrupts and take
ni->size_lock before the overwrite fast-path return?

ntfs_inode_attr_pwrite() is the sole caller, already holds
mrec_ni->mrec_lock, and already read ni->data_size directly without
size_lock.  Taking read_lock_irqsave(&ni->size_lock, flags) here adds
avoidable locking overhead to every in-place attribute write such as
ntfs_ib_write(), where old_data_size is not even used.  Passing
old_data_size in from ntfs_inode_attr_pwrite(), or reading it after the
initialized_size check, avoids this on the fast path.

[ ... ]

> @@ -4117,6 +4155,70 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(s=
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
> +		truncate_inode_pages_range(vi->i_mapping, keep, LLONG_MAX);
> +	}

[Severity: Medium]
Does passing LLONG_MAX to truncate_inode_pages_range() wrap end to 0 on
32-bit architectures?

truncate_inode_pages_range() only sets pgoff_t end =3D -1 when lend is -1;
LLONG_MAX takes the else branch and computes (lend + 1) >> PAGE_SHIFT,
whose lower 32 bits are zero when pgoff_t is 32 bits.  Full folios past
keep are then skipped before __ntfs_attr_truncate_vfs() frees their
clusters with pagecache_truncated set to true, leaving stale uptodate
folios cached in vi->i_mapping that can corrupt internal metadata when the
attribute grows again.  Calling truncate_inode_pages(vi->i_mapping, keep)
avoids the overflow.

[Severity: Medium]
Can truncate_inode_pages_range() discard dirty folios belonging to a
concurrent writer on AT_ATTRIBUTE_LIST?

For internal attributes, ntfs_inode_rollback_enlarge() truncates the page
cache without holding mrec_lock or filemap_invalidate_lock, before
checking whether another writer took over the extension.  On a compressed
file, ntfs_compress_write() -> ntfs_write_cb() ->
ntfs_attr_update_mapping_pairs_locked() -> ntfs_attrlist_update_locked()
writes AT_ATTRIBUTE_LIST without holding base_ni->mrec_lock, so it can
race with a thread holding base_ni->mrec_lock such as
__ntfs_write_inode() or a named-stream update:

CPU0                              CPU1
ntfs_inode_attr_pwrite()
  ntfs_enlarge_attribute() fails
  mutex_unlock(&mrec_ni->mrec_lock)
                                  ntfs_attrlist_update_locked()
                                    ntfs_inode_attr_pwrite()
                                      takes over extension, dirties
                                      folios >=3D keep
  truncate_inode_pages_range(
      ..., keep, LLONG_MAX)       <-- drops/zeroes CPU1's dirty folios
  mutex_lock(&mrec_ni->mrec_lock)
  sees size change, skips shrink

The racing writer's dirty data in AT_ATTRIBUTE_LIST is silently lost or
zeroed while the extended metadata remains on disk, corrupting the
attribute list.

> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	if (filemap_range_has_writeback(vi->i_mapping, keep, LLONG_MAX)) {
> +		if (stream)
> +			i_size_write(vi, ni->data_size);
> +		mutex_unlock(&mrec_ni->mrec_lock);
> +		return;
> +	}

[Severity: Medium]
Will filemap_range_has_writeback() abort the deferred rollback for every
non-empty resident named stream that was converted to non-resident?

For named streams, truncate_setsize(vi, old_data_size) zeroes the tail of
a partial folio straddling old_data_size but leaves the folio cached and
dirty.  When a non-empty resident stream is converted to non-resident,
ntfs_inode_attr_pwrite() snapshots old_alloc_size as 0 so keep equals
old_data_size (< PAGE_SIZE), and __ntfs_attr_make_non_resident()
unconditionally dirties folio 0 via iomap_dirty_folio() because sync is
false for named streams.  filemap_range_has_writeback() then starts at
keep >> PAGE_SHIFT (folio 0), hits folio_test_dirty(), restores i_size to
the extended ni->data_size, and returns without shrinking the attribute,
leaving the failed write's extension and newly allocated clusters leaked
on disk.

[Severity: Medium]
Can a concurrent reader repopulate clean uptodate folios past keep before
rollback lowers vi->i_size and frees the clusters?

truncate_inode_pages_range() runs while vi->i_size is still new_data_size,
and filemap_range_has_writeback() only checks for dirty, locked, or
writeback folios.  A reader that does not hold base_ni->mrec_lock, such as
ntfs_filldir() -> ntfs_reparse_tag_dt_types() -> ntfs_attr_readall(), can
instantiate clean uptodate folios >=3D keep in that window:

CPU0                              CPU1
ntfs_inode_rollback_enlarge()
  truncate_inode_pages_range(...)
                                  ntfs_inode_attr_pread()
                                    isize =3D i_size_read(vi)
                                    mutex_unlock(&mrec_ni->mrec_lock)
                                    ntfs_read_metadata_folio() >=3D keep
  mutex_lock(&mrec_ni->mrec_lock)
  filemap_range_has_writeback()   <-- misses clean uptodate folio
  __ntfs_attr_truncate_vfs(...)   <-- frees clusters, folio stays cached

Because __ntfs_attr_truncate_vfs() shrinks with pagecache_truncated set to
true, those stale uptodate folios remain in vi->i_mapping and are returned
by ntfs_read_metadata_folio() after the attribute re-expands, corrupting
internal metadata.

[Severity: Medium]
Could flushing and checking only [keep, LLONG_MAX] race with background
writeback that already cached a contiguous wpc->iomap spanning past keep?

ntfs_writeback_range() caches the contiguous extent up to allocated_size
in wpc->iomap across writeback_iter() iterations without revalidating it
when the next folio falls inside the cached range.  Under WB_SYNC_NONE
writeback, a dirty folio below keep can cache an extent covering clusters
past keep that rollback then frees:

CPU0                              CPU1
ntfs_enlarge_attribute()
  expands [0, 4096) -> [0, 8192)
  lookup fails, unlocks mrec_lock
                                  ntfs_writepages()
                                    locks folio 0 (< keep)
                                    caches wpc->iomap [0, 8192)
                                    submits folio 0, pauses
ntfs_inode_rollback_enlarge()
  drains/checks [4096, LLONG_MAX]
  frees cluster 1 (reallocated)
... another write re-extends vi
    and dirties folio 1 ...
                                  writeback_iter() resumes
                                    picks up dirty folio 1
                                    reuses stale wpc->iomap
                                    writes folio 1 to cluster 1
                                      <-- corrupts reallocated cluster

Folio 1 is written directly to the cluster that was freed and reallocated
to another file, silently corrupting on-disk data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222060504.1385=
651-1-zenghongling@kylinos.cn?part=3D1
