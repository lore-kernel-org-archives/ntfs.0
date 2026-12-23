Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999865;
	b=4pDw/k9QECtqeLsOWDXh1m5hQdx6bXNIcifxWU8xoylXLZQgjvdVphUj8UtnibKoA0OA
	 ad/hOK8GCRt81zkus3sGtBVqA+IbKkndUrMEk4oendYUfPt6NGKZFglsQ2St8HHvF4bB9
	 g4llgvVJ17vCw4ymffev0fVG6n2FGQHx205PxpkPjqPFsF0ps6GHV6gMlKwGuLtaYxXOF
	 7lM1KU9J3BiaRlsND11RhjxWI0LhNdnSQfc+Eon2oqq8lbTVcWlsFJYG4wVkFvJIXUA1h
	 N3I17yYV1Qaa3JKRIxL2TwabAOcw6ONFKs/cN0yMStQvWsRT5aJhcyhAkxp7U8Z7r5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j0KvBueI7ttlAFBIngPkgVY9Y0EmOQ1P90nmOZO8xyU=;
	b=mY6tS2liDNyHXa1bg0P8auATZi8PKlsRpnwkhHYVuwuypyxYqs2uYcj/btmDB0UvtqV3
	 kf4lt1d/3437clsVN0wMTTpf2w4lUV5ExHWRvgBQIr7ZAiM4JGLdhkhD9l9DZe0fgFNUV
	 vMOw29qC2izQClTcsXT3qbiErvnKC+lRQyPOU0EZzZtVdiSkAc021rg8BJRozrYkAwlmp
	 dFAVLCGtQRp4fHS1GxhgfkHKwkyYRaNsQXso8WfEQf9uZD4Zkb72QNA1fpuNph7l0dpsp
	 o3WmS1Zmn6qy68pJeoreA2IGNdg08Q/7xMZDgPfYwRe+F0kqFtei6K120PyX/I/qkVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQp60RZs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A66606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 04:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQp60RZs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18EB41F000D9;
	Wed, 23 Dec 2026 04:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999865;
	bh=j0KvBueI7ttlAFBIngPkgVY9Y0EmOQ1P90nmOZO8xyU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dQp60RZsXAeZ4+DHQyEXMutT6cZxwdtIk+2y9BlRQfU8x1HQvASHfTxYd/UE3ETH7
	 buXX2hk/ERberdFYnnQ3g8iZEfhgCIFl3Tk5Kb7nRG2GuiWYK9b/+Y2SZMVN2F27HG
	 SUllJDjg8xnfYCxH7l/BL1iBx8xj5KS2qnw7uBUEJFUSvENhA5HJzowvFVSP/zYBJp
	 Dx+a98gmlv1CI91Szk4hR8znY6umLZoTuoTDMq0gZp32IeaNPGKEePXYq8SZr+8IVt
	 /GHfbKoMsVshfzQWWQn82qywjGw8cmj7kfqSXvjjichhSZCWBNC5298PIWyBwx78RG
	 IeOvvSFLDk4Zg==
Message-ID: <sashiko-outbox-285483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 1/6] ntfs: roll back the size update when the
 attribute lookup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223040018.1875121-2-zenghongling@kylinos.cn>
References: <20261223040018.1875121-1-zenghongling@kylinos.cn>
 <20261223040018.1875121-2-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 04:24:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: unlocked pagecache truncation in
  ntfs_inode_rollback_enlarge()
- [Medium] ntfs: rollback races with cached wpc->iomap writeback past
  keep
- [Low] ntfs: redundant size_lock acquisition on
  ntfs_enlarge_attribute() fast path
--

commit eda792254e28ccbb8e0c6212e545d55e7d9aef7e
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: roll back the size update when the attribute lookup fails

This commit rolls back the attribute truncation in ntfs_enlarge_attribute()
when the subsequent ntfs_attr_lookup() fails.  Resident attributes are shru=
nk
in place under mrec_lock, while non-resident attributes defer pagecache
truncation and cluster deallocation to ntfs_inode_rollback_enlarge() after
releasing mrec_lock.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index e2618ef8426a6..b0e2676868fc0 100644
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
Is taking ni->size_lock with read_lock_irqsave() needed before the
pos + count <=3D ni->initialized_size early return?

ntfs_inode_attr_pwrite() is the only caller, already holds mrec_ni->mrec_lo=
ck,
and already reads ni->data_size directly right before calling
ntfs_enlarge_attribute().  Doing an interrupt-disabling rwlock cycle here a=
dds
unnecessary lock and cacheline overhead on common in-place overwrites such =
as
ntfs_ib_write() and ntfs_ioctl_stream().  Passing old_data_size in or readi=
ng
ni->data_size after the early return would avoid it.

[ ... ]

> @@ -4117,6 +4155,69 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(s=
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
> +		truncate_inode_pages(vi->i_mapping, keep);
> +	}

[Severity: Medium]
Can truncate_inode_pages() here discard dirty folios written by a concurrent
writer on an internal attribute?

For a non-stream attribute such as AT_ATTRIBUTE_LIST,
ntfs_inode_rollback_enlarge() runs without mrec_ni->mrec_lock or any mapping
lock, and truncates pages before checking under mrec_ni->mrec_lock whether
another writer took over the extension.  ntfs_compress_write() ->
ntfs_write_cb() -> ntfs_attr_update_mapping_pairs_locked() ->
ntfs_attrlist_update_locked() writes AT_ATTRIBUTE_LIST without
base_ni->mrec_lock, so it can race with a base_ni->mrec_lock holder such as
ntfs_create_named_stream() or __ntfs_write_inode():

CPU0                                CPU1
ntfs_inode_rollback_enlarge()
  filemap_write_and_wait_range(...)
                                    ntfs_inode_attr_pwrite()
                                      mutex_lock(&mrec_ni->mrec_lock)
                                      ntfs_enlarge_attribute()
                                        ni->initialized_size =3D ...
                                      mutex_unlock(&mrec_ni->mrec_lock)
                                      ...
                                        dirty folios >=3D keep
  truncate_inode_pages(..., keep)   <-- drops CPU1's dirty folios
  mutex_lock(&mrec_ni->mrec_lock)
  filemap_range_has_writeback(...)  /* false, folios already evicted */
  /* skips shrink, keeps advanced initialized_size */

CPU1's dirty metadata folios are silently dropped (or partially zeroed when
keep is not page-aligned), while ni->initialized_size remains advanced over
unwritten clusters.  Subsequent reads via
ntfs_read_iomap_begin_non_resident() then map those clusters as IOMAP_MAPPED
and expose stale disk contents.

> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	if (!stream &&
> +	    filemap_range_has_writeback(vi->i_mapping, keep, LLONG_MAX)) {
> +		mutex_unlock(&mrec_ni->mrec_lock);
> +		return;
> +	}

[Severity: Medium]
Could flushing and checking only [keep, LLONG_MAX] race with background
writeback that already cached an extent past keep in wpc->iomap?

ntfs_writeback_range() caches the contiguous run up to allocated_size in
wpc->iomap across writeback_iter() iterations without revalidating it.  If a
WB_SYNC_NONE writeback pass starts on a dirty folio below keep while the
attribute is temporarily extended, it can reuse that stale mapping after
rollback frees the cluster:

CPU0                                CPU1
/* old_data_size =3D old_alloc_size =3D keep =3D 4096, folio 0 dirty */
ntfs_inode_attr_pwrite()
  expands to 8192 (cluster 0 + 1)
  ntfs_attr_lookup() fails
  mutex_unlock(&mrec_ni->mrec_lock)
                                    ntfs_writepages() (WB_SYNC_NONE)
                                      folio 0 (< keep)
                                      ntfs_writeback_range()
                                        caches [0, 8192) in wpc->iomap
                                      unlocks folio 0, pauses
ntfs_inode_rollback_enlarge()
  [4096, LLONG_MAX] has no folios
  frees cluster 1, i_size =3D 4096
/* cluster 1 reallocated to another file */
/* later write re-extends vi to 8192 and dirties folio 1 */
                                      writeback_iter() picks up folio 1
                                      ntfs_writeback_range()
                                        reuses stale wpc->iomap
                                        <-- writes folio 1 to cluster 1

Folio 1 is written directly into the freed cluster that now belongs to anot=
her
file or metadata block, silently corrupting it while losing the write to the
attribute's actual cluster.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223040018.1875=
121-1-zenghongling@kylinos.cn?part=3D1
