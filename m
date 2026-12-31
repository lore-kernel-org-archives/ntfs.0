Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798747685;
	b=cloBjzMkqeBnvGOhF2GLf6K48JSiOHDU7JFVbZj3Aum++IC+Bk4VrykBB6BEu5rzHPx2
	 pOi+nk6pbaJISOyjrUteYnPwXdg0Cll2ZMbKPxCC7Zq1zciTQCmhEHe0yxHEsPGYXqm9G
	 wF6fTCaBimF7fHYi98D3CIP8onDQYIROapEmJGxCWfpnv/KlrFvIFgjhHp31tafG7PnEz
	 48WROrJfutDYbxWVXNaR9PKcwqcv2uwSlNWLVe6vWWThbvPqGCjy4m5o74NB+HNbV7Mq1
	 ViOianzhQhYkszwCzg1FjoC/4G5f7sQtjn32CUwpKROeH5sb8IeVzeZpNfS5Qv8ak6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/4mJR3bSTSPsDGOfHZcicB/v+ca0i50X0upffCRc0HE=;
	b=peCrFXkef8QEglZkGN5z74yIyGuct6uVfuQNEfthwKgIQFSootbi02vVISlFebp8RNNH
	 yEsGeGWoGnL36l+q2GCGoChbw4hm/0GPNtgSrXnitPMNFJe3aGkAhOyC8Rv5k42B8cnN7
	 N2+PfBVdRVrc2bkt7kVNUFOyPGyIiX157kFk9avWVYBMYV1/3OLvxbRJ/5yaAK4lPeOct
	 +RKFHBOCMpAWczmWYaZHxzO1Z3//DeuONmkLRdMEQ8tmRx84BUHhCDb6cAe+NjyKMS/rr
	 OWU8n1MT1lpkI5ICUDVdSvz2VI3tAMYoqKveWf1XRk5yTOvQQl4sDJI87apsFHaL32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fd63IYaA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BA9606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 20:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fd63IYaA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6DA1F000C4;
	Thu, 31 Dec 2026 20:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798747684;
	bh=/4mJR3bSTSPsDGOfHZcicB/v+ca0i50X0upffCRc0HE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fd63IYaAOWFyJJM0G6eXA4aCgJbmpV+Ka+T+B6C/A0+jvrExmaR8nDEkxqeGNJemw
	 luUyXYBdQkxlpkeuNhkVVv/7gfxkw+n+7QPvZR26bYO3KSGsqr1MypBeDDWeq2bOmv
	 gJ7qPnIxnlePHWnlOBHHwMrWqM3nOZH7SFZRknORewNtRXPOuQoDhlACOi2gvGEMcO
	 DC7SKtA7b6I2RwTwrgxqVtjD8Ae5Goe5F/KjHUQHMHfLOzapKwqQsR7Sh+hOPZ2rxA
	 ZuLOkRl+ty+qlsFv8UuNfJI0A+u+gjWy7f0vsITI5NGsJP42xwCszbSOzTtY/6IA9n
	 v+lORtwY8VI3g==
Message-ID: <sashiko-outbox-294238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 9/9] ntfs: stop readdir in an index that is not a
 tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-9-03cc4734122a@proton.me>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
 <20261231-ntfs-metadata-folio-nofs-v8-9-03cc4734122a@proton.me>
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
Date: Thu, 31 Dec 2026 20:08:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: per-batch nr reset and end_in_iterate gating defeat
  non-tree limit
--

commit c2fd4d249c89f8c6471b25d45ca9b7d14195430d
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: stop readdir in an index that is not a tree

This commit counts directory index entries visited in ntfs_readdir_fill()
and returns -EIO if the count exceeds what can fit in the index, while
also checking for fatal signals during the walk.

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index f397f8b485b76..2fab858aaa5b9 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c

[ ... ]

> @@ -789,6 +810,7 @@ static int ntfs_readdir_fill(struct file *file, const=
 struct dir_context *actor,
>  	struct rb_root ra_root =3D RB_ROOT;
>  	struct file_ra_state *ra;
>  	unsigned int nofs_flags;
> +	u64 nr =3D 0;
> =20
>  	*used =3D 0;
>  	mutex_lock_nested(&ndir->mrec_lock, NTFS_INODE_MUTEX_PARENT);

[ ... ]

> @@ -934,6 +956,19 @@ static int ntfs_readdir_fill(struct file *file, cons=
t struct dir_context *actor,
>  		if (!next)
>  			break;
>  nextdir:
> +		if (!ntfs_readdir_fits(ictx, ++nr)) {
> +			if (!private->not_a_tree)
> +				ntfs_error(sb, "Index of directory inode %llu is not a tree.",
> +					   ndir->mft_no);
> +			private->not_a_tree =3D true;
> +			err =3D -EIO;
> +			goto out;
> +		}
> +		cond_resched();
> +		if (fatal_signal_pending(current)) {
> +			err =3D -EINTR;
> +			goto out;
> +		}
>  		if (ie_pos < actor->pos) {
>  			ie_pos +=3D le16_to_cpu(next->length);
>  			continue;

[ ... ]

> @@ -1075,7 +1110,10 @@ static int ntfs_readdir(struct file *file, struct =
dir_context *actor)
>  			 */
>  			private->key_length =3D 0;
>  			private->end_in_iterate =3D false;
> +			private->not_a_tree =3D false;
>  		} else if (private->end_in_iterate) {
> +			if (private->not_a_tree)
> +				return -EIO;
>  			kfree(file->private_data);
>  			file->private_data =3D NULL;
>  			return 0;

[Severity: Medium]
Can resetting nr on every ntfs_readdir_fill() call allow a damaged non-tree
index to bypass ntfs_readdir_fits()?

Because nr is local to ntfs_readdir_fill(), each batch in ntfs_readdir()
and each getdents64() call gets a fresh entry budget.  A damaged index
with shared child blocks of skipped FILE_NAME_DOS entries can walk nearly
the full budget per batch before filling buf with visible entries.

Each batch then returns 0, allowing O(N^2) traversal and a clean end of
directory instead of -EIO.

Even when ntfs_readdir_fits() triggers after visible entries were buffered,
private->not_a_tree is set without setting private->end_in_iterate.
do_getdents() drops -EIO once names are copied to userspace, and the next
getdents64() call skips the private->not_a_tree check in ntfs_readdir().

That next call then re-enters ntfs_readdir_fill() with nr =3D 0 and walks up
to the full budget again under ndir->mrec_lock.  Persisting nr in struct
ntfs_file_private (reset only when actor->pos !=3D private->curr_pos) and
returning -EIO whenever private->not_a_tree is set would fix both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ntfs-metad=
ata-folio-nofs-v8-0-03cc4734122a@proton.me?part=3D9
