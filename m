Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027855;
	b=z/GNhjGZqFGxnMMRP0sx0FuWOHnKm//y7zjGyOoxEy/rcQ1O+DkUl2DK2UEocl9mdeQa
	 XUBkpryQoS5NehlNiXbI3Z7dsh47awf+I29FyimebwnIWJjbHVCl/xdG6BIK/RtyVaTjP
	 MWlTQsYrqf2W2MFMgsX/D1citpHzTtZ2I0AEXXsubcZjDstI7+Bx/gh4P1OEw6zTncYdA
	 k50EQ6y5mj5dVCqkPe16ipdWptKi+1jwkLZtnnxNpttRuskuQh2SEjc7x+7KYjA6ytM4q
	 ZVt07RcEZfVNzElRqmz8y84VTiljjuiRSH122ZrDvGGc2HLhzW10jlmZovaHhMy/4Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027855;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mgFuuSblUoDfwfChDwD2smppG3RxzBeNQ5WgmXbj3Go=;
	b=rMkfIKno1jHRgMfPTLWO4XT0uoBWiG/EKHjefmtybfkiWhdPWyVGmIdz62kNdOoFBu0n
	 Obo6Jc9mMadc8kPVt95ImkzhVDjoqxSX5zFwNkrT5NUNFVgfk2HczuD+INTW/qY+9AExv
	 C/Mj62xf+TrGDirjMUawfoBQ6rVNiXqRC/j2+6k6PfAw1sO2U4+LbKnieUQ1vM3032glJ
	 zJ8hQMINrpreMKc2prS8yA/m1hHdOsCMzRih0imFSnagjrLg6S4KgRcfm7rU5dakZW38U
	 PIao1zpwHEUrB9Rm7ftjzJGrSIJ9L9+8dYMfi4crkDSxt42LQegX5RY69le2s1sYXiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPrEWovc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C408606A327
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPrEWovc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 443721F01562;
	Fri, 11 Dec 2026 22:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027855;
	bh=mgFuuSblUoDfwfChDwD2smppG3RxzBeNQ5WgmXbj3Go=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NPrEWovcdWkZUrTXdySjiA4PqRc4jhMjHoS3dKVqxvsGvtd1eptp1sZXv4negsJWt
	 mp3ie/B90HC+Fgz9xsmnsv/N8KoTJMhgTWkwAnSqoZQHJ7TzmWzphRE6G4ugLlDGVB
	 gXhAatkCseFWG4DsLCRUT+HH90Se+yiD/AtB1s/4lKS9nkVhCXY0M4elNgpN8Yjzbe
	 vWoAymlM5WptwXFI96IYWpxvWjU7jPZRInfPCXovo3SXQdgJvTRckJcODQ6dLzM0rc
	 Szqe0KEXcjwhDO7mKxoLKCOkyxJ18vSVItONQDb2Cal02EvVJ16LxWVXUtmeA/CL2q
	 yPnOcsXpA/aAQ==
Message-ID: <sashiko-outbox-264672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 11/18] ntfs: revalidate a buffered write's mapping
 after its clusters were allocated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-11-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v9-11-989a44664d2d@proton.me>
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
Date: Fri, 11 Dec 2026 22:24:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: persistent per-folio runlist.lock slow path in
  ntfs_iomap_valid()
--

commit 3e75585be379f74b972b8c6b1071be1827309170
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: revalidate a buffered write's mapping after its clusters were allocat=
ed

This commit adds a per-inode allocation sequence counter bumped in
ntfs_attr_map_cluster() and wires up ntfs_iomap_valid() to detect when a
buffered write's delalloc mapping has had its clusters allocated
concurrently.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 5c2911d2cb08e..a299e617f4b61 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -79,8 +79,55 @@ static void ntfs_iomap_put_folio(struct inode *inode, =
loff_t pos,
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
Can returning true after a validity_cookie mismatch leave ntfs_iomap_valid()
stuck on the runlist.lock slow path for the rest of a buffered write?

Because iomap is const, returning true does not refresh
iomap->validity_cookie.  On a large buffered write into a hole, a single
IOMAP_DELALLOC mapping can cover many 4 KiB folios.  Once writeback or a
write fault allocates clusters elsewhere in the inode, ni->alloc_seq moves.

Every remaining folio in the mapping then misses the fast path and takes
down_read(&ni->runlist.lock) under folio_lock() in iomap_write_begin().  Th=
at
repeatedly stalls behind writeback's down_write(&ni->runlist.lock) in
ntfs_write_da_iomap_begin_non_resident() during cluster allocation.

Returning false on a cookie mismatch (as xfs_iomap_valid() and
ext4_iomap_valid() do) would keep ntfs_iomap_valid() lockless and let
->iomap_begin() refresh the cookie.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v9-0-989a44664d2d@proton.me?part=3D11
