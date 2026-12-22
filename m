Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946680;
	b=SrnDrOdJOfyL7WcyVhNp7XnAVb/t2477qeEBn/4u4r7NFBuE9JrKwvH1FzBmAvkfgnAP
	 YYIacwAm8mMPjQVOhUgG8QBmfeXqL3xjqe4C5L80GfXjqgP5HLWoxB3pXmzWuzkWNT8d1
	 Xw+Z9ex/WDXV/k5cD4MKib3KjxucipVE7Dg+WA4PqyP7K+mA0uoOcCq+gR+wgG8Lwdxos
	 v+yFQF57QK5+smUZMIuObqq2cp3oPQ399aq4+DzcZ+Z4AyXSz06cNw1a9wd9f0ELbKpul
	 BRdZkUqRFMctX4Lbp+92f2g+SrtCoxPhlA8oaGhLBIOzqr0AkZFa1/xfrxE/sWBubJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i+wG1vdMHx6DSLy61Vek7hl5EKEaa+9jZgCaaL0ivsY=;
	b=vnMqlF7KO8YHC96PxPGH2BeSEuOSC9FrJ0cIy4eFPLSuCeq+0D5ZZdM0ZVJihs6T8ZWB
	 c8TALBAXUGXtcJPdSwF/DQ2rYNvpVdsHUb7UFj/jofw5vYm6OWn3ecp4xv5aNqg5XmgHW
	 /+NdRrWVSdRYUZHFFKlX397gHOGWKOrVzs0/oo5s3lpdJVYcEj3hsaSG+WgyX0RZsL1PH
	 uKmsjf1sGhoNJfq5qVphgQqedUV7HMd21QtxVziAkkkZapWGkksI6dk7avpQ2JrKatOOS
	 CcHhfRozFi6rlq+4QyyBsAwZYs0B5HJ5aL9Yu2VfToS/kcq80+M5f/sh8mLX0xcnHoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NON/Yyf1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D176606A33A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NON/Yyf1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533F81F000D9;
	Tue, 22 Dec 2026 13:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946680;
	bh=i+wG1vdMHx6DSLy61Vek7hl5EKEaa+9jZgCaaL0ivsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NON/Yyf1IAZz9/PzrKumo7k0jz4+jnZ6N1BBZ6gL8GbHfjgjRHqb/d6xdLy+y2jOZ
	 gCs2HUbe8GsJsjMPueahgbXztywaL4qVGSa2ulI5tIedcdVa7ZkH6vjyIptL5nDd46
	 /IcjI3sdFXIytOZuOIu7IPy88a6C85V59tUB/wgo4Fn9+K8Z+mH2JSWPk6cvYJ4ETR
	 N9sstLuYZNExmM5KfOkGard2GiPamVnmTFXCHhmV+5aD2WNPywpG3+wlOQL710vFG8
	 VkbQy1BnXv1n48ovmj+hrHbCQuBifDj6RbYdLaJjjEdZak9e9JjLrsL+s7ffCtqDyA
	 5Jge3K4oIRn9A==
Message-ID: <sashiko-outbox-284405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 13/14] ntfs: zero what a compressed write leaves
 before it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-13-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
 <20261222-b4-ntfs-compress-fix-v7-13-f530d07951cd@proton.me>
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
Date: Tue, 22 Dec 2026 13:37:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: unconditional hole punch in ntfs_compress_zero_gap()
  degrades sparse I/O
- [Medium] ntfs: recursive ntfs_compress_write() doubles vmap churn and
  rewrites holes
--

commit 5e2735632252c0c653a2ab88ee75e33d6c008b1a
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero what a compressed write leaves before it

When a compressed write starts past ni->initialized_size, this commit
rewrites the compression block containing the old initialized size with
zeroes in its tail and punches out any whole compression blocks between
that block and the write offset.

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index ccec106a5de6b..cd996f4cb29ba 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -1615,6 +1615,40 @@ static int ntfs_write_cb(struct ntfs_inode *ni, lo=
ff_t pos, struct page **pages,

[ ... ]

> +static int ntfs_compress_zero_gap(struct ntfs_inode *ni, loff_t pos)
> +{
> +	loff_t cb_size =3D ni->itype.compressed.block_size;
> +	loff_t init_size =3D ni->initialized_size;
> +	loff_t start =3D round_up(init_size, cb_size);
> +	loff_t end =3D round_down(pos, cb_size);
> +	struct kvec zero =3D { page_address(ZERO_PAGE(0)), 1 };
> +	struct iov_iter iter;
> +	int err;
> +
> +	if (init_size < start && start <=3D end) {
> +		iov_iter_kvec(&iter, ITER_SOURCE, &zero, 1, 1);
> +		err =3D ntfs_compress_write(ni, init_size, 1, &iter);
> +		if (err < 0)
> +			return err;
> +	}

[Severity: Medium]
Does calling ntfs_compress_write() recursively here double the workspace
allocation and vmap() churn on extending writes across a compression-block
boundary?

Because ntfs_compress_write() calls ntfs_compress_zero_gap() before
allocating pages, ctx, and ws, each extending write with an unaligned
initialized_size allocates ~108 KiB (for 64 KiB compression blocks) and
runs vmap()/vunmap() twice.

If the block containing init_size is already an LCN_HOLE, the recursive
call also fills, LZNT1-compresses, and hole-punches the full block.
Reusing the outer workspace and skipping the rewrite for an existing
LCN_HOLE would avoid both overheads.

> +	if (start >=3D end)
> +		return 0;
> +
> +	mutex_lock(&ntfs_base_inode(ni)->mrec_lock);
> +	err =3D ntfs_non_resident_attr_punch_hole(ni,
> +			ntfs_bytes_to_cluster(ni->vol, start),
> +			ntfs_bytes_to_cluster(ni->vol, end - start));
> +	mutex_unlock(&ntfs_base_inode(ni)->mrec_lock);
> +	return err;
> +}

[Severity: Medium]
Should ntfs_non_resident_attr_punch_hole() be skipped when [start, end)
already contains only LCN_HOLE runs?

On a sparse extending write, ntfs_expand_for_write() already fills the gap
with LCN_HOLE entries before ntfs_compress_write() runs.  Calling
ntfs_non_resident_attr_punch_hole() unconditionally still duplicates the
entire runlist and rebuilds all mapping pairs from VCN 0.

ntfs_attr_replace_clusters() then calls ntfs_cluster_free_from_rl(), taking
the volume-wide vol->lcnbmp_lock write lock only to free zero clusters.
Checking under ni->runlist.lock for any allocated run (lcn >=3D 0) before
punching would avoid both the metadata rewrite and the lock contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v7-0-f530d07951cd@proton.me?part=3D13
