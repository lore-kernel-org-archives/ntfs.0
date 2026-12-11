Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990859;
	b=nugs85/4LOiW5GWSSQuLQ10kjaZ5JU1sxbbwsdMkM2AJUUbCRfIwPyvJGuAoDW8mu7aP
	 TmYWp+7z+03hjqnyiGApAtBPjUc/RXN96TFQtT053zhmucVv9DfTAbJ+Yt9g3XkOgHUVE
	 7x0OHbzRRdoXISQ4KxcT2S0OXqij1+e1KrkMx8lhyUGEQSDTPg5RIhfsU2EYQhXz238kR
	 OTeLPPOKvJR9cwIS3Kz+vij4Va3Vn0zzsIr2QySOzdo0MyJvUbGksHhTGLZ0N55tb+yPh
	 G/j6Ai1Y3kgdBtIUTHawSvcH5kjRWUEg8Kj5OIvC02Pk8ViblRs4siclYVGjiZMtvvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990859;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j5c3KLeOE+++zgZwVeah8sJ323rfITk56jlnWJHQW+8=;
	b=epiEXvyeoW2troKkDFqeZtnebfXN1PhbgDaupLHXQE1N7VvHMPdo4Lw9DK+bztbbg8pS
	 7DMtWNFUwLJBTqv441NB6ZTspvzRdvcwjJyfAEsCjkLjFfFEowtR0uHqgs7f84lHD274l
	 btloSi3K2GVyEPRhbAXqF3/A2P6qK3T39Gr6IhnH8bnDFSZByNapLdqd1KBrRVTkiqtBp
	 cPK4Fp2x5FxgFQUy2MF0zyAOq4TvIWxbqezFn/+aiKOCYQc77W7xKTuTF2eq49wVLmaq6
	 MTiEHFg/ftSDl8DPmHEPK/48Pd2Uuf5PiTGFuGRH757Zpgz0PmQZuGxI3OlxyOy/lDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWghyfGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EA4606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 12:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWghyfGj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF1D1F0092B;
	Fri, 11 Dec 2026 12:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990859;
	bh=j5c3KLeOE+++zgZwVeah8sJ323rfITk56jlnWJHQW+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZWghyfGjmJFtuEU1+PHUgtkKid4k4auohX/h+BhbG1wN7GwhJ9vrxuQWcKz3xPLsW
	 YX22SiIEqEDuIU0o+1mmxXJA7ED4DAFnq2hhQ4DLVrB1z7N/V1oEV7vuoXpYCQoI9x
	 ls2XXQ3qsajAx6hltJNUj+rs+p1u4e8MNZNRRKaznzOqy8TKDktrps4wdroZw5J4wx
	 wtdenmk3OqslxieXI8VkTEYeb9PUOx97M8b3RkwOzq29ONxcAqFDtQuH1zaU4SzOpZ
	 bKu7wnP/4pdBLdWofIvSFMrNqiRA1a7zaOqUBPQEtxkKxxNBhkppjfC8lDKsj+v4lv
	 kjjU7svPaAG8A==
Message-ID: <sashiko-outbox-263338@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 11/18] ntfs: revalidate a buffered write's mapping
 after its clusters were allocated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-11-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-11-41e2bcd7b099@proton.me>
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
Date: Fri, 11 Dec 2026 12:07:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: data race on runlist.rl_hint in ntfs_iomap_valid()
- [Medium] ntfs: persistent per-folio runlist.lock slow path in
  ntfs_iomap_valid()
--

commit 82e7235db87be94320330bd3916cc0e98465557c
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: revalidate a buffered write's mapping after its clusters were allocat=
ed

This commit adds a per-inode allocation sequence counter and an
iomap_valid() callback so buffered writes detect when concurrent cluster
allocation has turned a delalloc mapping stale.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 294241594baaa..3d5a71416fc63 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -79,8 +79,55 @@ static void ntfs_iomap_put_folio(struct inode *inode, =
loff_t pos,
>  	folio_put(folio);
>  }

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
> +
> +	vcn =3D ntfs_bytes_to_cluster(vol, iomap->offset);
> +	end =3D ntfs_bytes_to_cluster(vol, round_up(iomap->offset + iomap->leng=
th,
> +						  vol->cluster_size));
> +	down_read(&ni->runlist.lock);
> +	rl =3D __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);

[Severity: Medium]
Can concurrent callers of ntfs_iomap_valid() race on ni->runlist.rl_hint?

__ntfs_attr_find_vcn_nolock() reads and updates runlist->rl_hint with plain
accesses, which is not safe under a shared down_read(&ni->runlist.lock):

fs/ntfs/attrib.c:__ntfs_attr_find_vcn_nolock() {
    ...
	int rh =3D runlist->rl_hint;

	if (runlist->count <=3D 1)
		return ERR_PTR(-ENOENT);

	if (runlist->count - 1 > rh && runlist->rl[rh].vcn <=3D vcn) {
		if (vcn < runlist->rl[rh].vcn + runlist->rl[rh].length)
			return &runlist->rl[rh];
    ...
}

A buffered write in ntfs_file_buffered_write() -> iomap_write_begin() holds
inode_lock without filemap_invalidate_lock, while a concurrent
ntfs_file_mmap_prepare() -> ntfs_extend_initialized_size() ->
iomap_zero_range() holds filemap_invalidate_lock without inode_lock.  Both
can enter ntfs_iomap_valid() on the same inode at the same time.

Besides the data race itself, if the compiler reloads runlist->rl_hint
between the range check and the return, it can return a runlist element past
vcn and let ntfs_iomap_valid() skip an allocated cluster, falsely validating
a stale IOMAP_DELALLOC mapping.  Using READ_ONCE()/WRITE_ONCE() for rl_hint
(or not updating it under a read lock) would prevent this.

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
Once ni->alloc_seq advances, does returning true here force every remaining
folio in the mapping onto the down_read(&ni->runlist.lock) slow path?

Because iomap is const, returning true leaves iomap->validity_cookie stale.
fs/ntfs uses 4 KiB folios and ntfs_write_simple_iomap_begin_non_resident()
does not cap the mapping length below the write size, so a large buffered
write can span thousands of folios under a single IOMAP_DELALLOC mapping.

Whenever background writeback or a write fault allocates clusters anywhere =
in
the same inode via ntfs_attr_map_cluster(), ni->alloc_seq bumps.  Every
remaining 4 KiB folio then takes down_read(&ni->runlist.lock) under the fol=
io
lock and serializes behind writeback's down_write(&ni->runlist.lock) in
ntfs_write_da_iomap_begin_non_resident(), which is held across cluster
allocation and mapping-pair updates.

Returning false on a cookie mismatch (as xfs_iomap_valid() and
ext4_iomap_valid() do) would let iomap_write_iter() remap once and refresh
validity_cookie instead of taking ni->runlist.lock on every folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me?part=3D11
