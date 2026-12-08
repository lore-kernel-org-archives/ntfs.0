Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758185;
	b=cCp+LeDsXPB05QbjU8mrwxzzGjHgs3rnptLCdfjdchs/nzfgC1sHE3d2QpLRWBdvQMzM
	 v9x8l2WpB4du+GtQcCa8gdopf7nRgk3UJpLRkTKDEy5iAoJuP5Uu/kg7T4BUVUVPfZP3S
	 xU1M5mlUeHim03kgrcRfhTeQ1vaPPXgAD6hGbkODfMCwbobGlUjmM0WGfGZseJqoI6UVo
	 K/bxwCRM7ACbggr2Nk19GLtEBqwuggTdW0kB/NypKRKEWsl6dj0IXDsCxiC/Ew4xaJDsO
	 Us5ynz+Yp0Vc00YqKvCLL0s5bk1Ay+dMCBoZmNwbtyw9C2C1GTzTag4DxZxhdBBWoFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758185;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jJocPTMHkU1NNk91xeLwKBMHvdsLEspZnBKOhewK9uI=;
	b=OOY9Uq2T1DiKvTc4Bzd1f6l4AS+AzEFp39ILKxTCqGDF/dvMh1eb6D27t2NdWSlNxKnJ
	 xWniG+yDOxs1aT/ZcSZaNamkW/gA5ZDlewoB3eVqYdjRycHtiR2evKnz/9LdgC/zwSuOU
	 Vorbmte6xB7eF0GWg36Nzwi6IoGwU8leXpcVH00IoJadHYzmypPC8zGswXJfTrrxsc92T
	 6I5xQyezbKDkUlmgqstKwLQTlx15ExkjYRu5kmRUqC6WLaH9zd/cTtkBmLMOYLdo9RTJC
	 k9/Sk9LMKgdmKRbI8Ke4VsJpCltfrJM6kXMLdiS214UZa7itJXGMxpdghIetQnYgdig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pl/N9BUQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF2A606A33B
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pl/N9BUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DCAB1F0092B;
	Tue,  8 Dec 2026 19:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758185;
	bh=jJocPTMHkU1NNk91xeLwKBMHvdsLEspZnBKOhewK9uI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pl/N9BUQl8aN3Y6Cz1qQRVFVE/6Ks7CbGtiGBeAIP0Ay4UPGucxl97a8eEDFnXvwi
	 8g1+a4fn1XB439Oz5JY4AUKw/l3+ulWw1E8w4Ckw9YuM+bYmU5RGngw00/YiVpR3O9
	 mfpA6JZiVe9BWZLtaSJ7RAGjnu73OyeW454orR/oSSZ8xyIoEI0Ts62gUMw8tzNzcX
	 kC/y2aV+NTNAmXKGGk+6GujvJOvdpQYaOYlAaeHrMVgXBjL2FTXIwuk/jBpOE2/xoT
	 AQGTqYvENsmSUumFdXfU6FEbTsLDDYGFN1JrNIiwp0tmCf0E4cuGqxXSu4YqDsbT1p
	 /MEn+Z3dWC7Eg==
Message-ID: <sashiko-outbox-257331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/17] ntfs: revalidate a buffered write's mapping
 after its clusters were allocated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-11-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v7-11-10746df5a0fa@proton.me>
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
Date: Tue, 08 Dec 2026 19:29:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: missing delalloc validity_cookie on iomap_zero_range()
  path
- [Medium] ntfs: persistent per-folio runlist.lock slow path in
  ntfs_iomap_valid()
--

commit 1c85ccf1d41f8a9149f5040eb141e908de31db29
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: revalidate a buffered write's mapping after its clusters were allocat=
ed

This commit adds a per-inode allocation sequence counter bumped in
ntfs_attr_map_cluster() and an ntfs_iomap_valid() callback on
ntfs_iomap_folio_ops so buffered writes revalidate delalloc mappings before
copying into a folio.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index bf8962731bb26..6f15b503c60fc 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -79,8 +79,55 @@ static void ntfs_iomap_put_folio(struct inode *inode, =
loff_t pos,
>  	folio_put(folio);
>  }
> =20
> +/* Never 0: a mapping with no cookie is not checked. */
> +static u64 ntfs_alloc_cookie(struct ntfs_inode *ni)
> +{
> +	return (u64)READ_ONCE(ni->alloc_seq) + 1;
> +}
> +
[ ... ]
> +static bool ntfs_iomap_valid(struct inode *inode, const struct iomap *io=
map)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(inode);
> +	struct ntfs_volume *vol =3D ni->vol;
> +	struct runlist_element *rl;
> +	s64 vcn, end;
> +	bool valid =3D true;
> +
> +	if (!iomap->validity_cookie ||
> +	    iomap->validity_cookie =3D=3D ntfs_alloc_cookie(ni))
> +		return true;

[Severity: High]
Does skipping validation when !iomap->validity_cookie leave
iomap_zero_range() vulnerable to the same stale-delalloc data corruption?

ntfs_iomap_folio_ops is also passed to iomap_zero_range() via
ntfs_seek_iomap_next, whose ntfs_read_iomap_begin_non_resident() returns
IOMAP_DELALLOC for LCN_DELALLOC runs without setting iomap->validity_cookie.
When __ntfs_extend_initialized_size() or ntfs_dirty_cluster_tail() zeroes
from a non-block-aligned offset inside a delalloc cluster whose preceding
bytes hold dirty user data, concurrent writeback can allocate the cluster
and flush the folio, and reclaim or POSIX_FADV_DONTNEED can evict it before
iomap_zero_iter() locks the folio.

Because validity_cookie is 0, ntfs_iomap_valid() returns true and
__iomap_write_begin() zeroes the preceding bytes of the block instead of
reading them from disk, silently corrupting previously written data.
Setting iomap->validity_cookie =3D ntfs_alloc_cookie(ni) under
ni->runlist.lock in the LCN_DELALLOC branch of
ntfs_read_iomap_begin_non_resident() would let iomap_zero_iter() detect the
stale mapping and remap it.

> +	vcn =3D ntfs_bytes_to_cluster(vol, iomap->offset);
> +	end =3D ntfs_bytes_to_cluster(vol, round_up(iomap->offset + iomap->leng=
th,
> +						  vol->cluster_size));
> +	down_read(&ni->runlist.lock);
> +	rl =3D __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
> +	if (IS_ERR(rl))
> +		valid =3D false;
> +	for (; valid && vcn < end; rl++) {
> +		if (!rl->length || rl->lcn !=3D LCN_DELALLOC)
> +			valid =3D false;
> +		vcn =3D rl->vcn + rl->length;
> +	}
> +	up_read(&ni->runlist.lock);
> +	return valid;
> +}

[Severity: Medium]
Can returning true after a cookie mismatch force every remaining folio in a
large buffered write onto the ni->runlist.lock slow path?

Since ntfs uses 4 KiB order-0 folios and ntfs_attr_map_cluster() increments
the inode-wide ni->alloc_seq on any allocation in the inode, background
writeback on an unrelated or already-copied extent makes
iomap->validity_cookie stale for the rest of an in-flight delalloc mapping.
Because iomap is const and the cookie is never refreshed when returning
true, every subsequent 4 KiB folio in the mapping acquires
down_read(&ni->runlist.lock) under the folio lock and stalls behind
writeback holding down_write(&ni->runlist.lock) in
ntfs_write_da_iomap_begin_non_resident() across cluster allocation and
metadata I/O.

Returning false on a cookie mismatch would keep ntfs_iomap_valid() lockless
and let ->iomap_begin() refresh the cookie once instead of taking
ni->runlist.lock on every folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v7-0-10746df5a0fa@proton.me?part=3D11
