Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029556;
	b=otkyJgxASSw+t2HTly0O9owvfyBIxVUVqLvh+fP7yeXrd8XCfSDWNA4FXvLeEjN2BLBr
	 5oMsH3OnVXV1EmU72IvG0oZzMSojd1o08SLVmC42BAZ+NTkxqk7eC4JhYok3vAMyQMbwl
	 MQxAjMDWrdleFSGGJ9n0UHCMwsyTupSavffIO9QlucP6UNLHqAFJ8yWR4QO6n+IXL8/Uk
	 Cs3O2qHR3cmcDIvO1jrplnZIbDW8GBVUus5maLyDjkKqZ34x48zh13DxJUnFROPCZRjOe
	 RzIkLkNqopqBfW4cUn1JirmY14g2jRZw1vpIqJBck+K4OgXMq/5Z7FQYnIi7WRtYYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x8vC56R1OeuVhEB/R7LDnNdA86A/mkb/R/XJO4L7Dn4=;
	b=ToT6TzTUARrdKNh0AIiSA2iPjcJDfA8hCx90mKw13mIroKy5PXH68ByTmh5J5DwAQMEc
	 /d4m+fNk+FB1iZMQJlffDeDIm7omz4CQC127t90heXkLNc1j1MGyQyaFQnkVD0LErz9Rg
	 DIiB7USDTk4L3nQOyjqlQHe2HChIOYkmtjl5cVH4EUiWKP9L9iJyyN3KuBZaMgcZjFvag
	 03EOJcdT4xP6K/JR03HU8tIL0Bdn/bDn33xCWrPHlHg9fBl2szBjT1x2Vo3MuRZ1OGEea
	 88p8MBUzQJQzELGoDUqC+Hq74k1ebOe/CKk3c7CndDbhWJBrC4wZYXrKZURRiG93yTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dStW2Kmy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33DD606A325
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dStW2Kmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 450281F01562;
	Fri, 11 Dec 2026 22:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029556;
	bh=x8vC56R1OeuVhEB/R7LDnNdA86A/mkb/R/XJO4L7Dn4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dStW2Kmy3iqlXBdLBq7PNCadvir5HOMY+5Uj0MOyrxwOlahQ7n5z3zOUlaQdXo3cG
	 Oy7kM6PGWOTdO8XoiPdLbq/1GRgV4rFSbHSJa/5wuftd3QZqYUqPdPfamalx9bcif/
	 LG8pU7eZAOvRzzNw4RhgXpNYoF+IbBdb+I76ucLwqKT/eTmw/L05mw6kk546hx6BjY
	 IS/lOZuVf0GOMZQpG2i+BNXj2kCiBc4PChc70XKibBnZh2qyhFzBk6/KWBLxYaNGvf
	 +2+L2k/3my7Kro/XVQB3gn9kTX7OjnXvoV+IIVqBcqi1S93FnWbem3t2A3kVpMGLnO
	 8+1Ln7iofEdEA==
Message-ID: <sashiko-outbox-264703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/6] ntfs: allocate and write a compression block run
 by run
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-compress-fix-v3-1-bb0a356aa6e2@proton.me>
References: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
 <20261211-b4-ntfs-compress-fix-v3-1-bb0a356aa6e2@proton.me>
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
Date: Fri, 11 Dec 2026 22:52:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: chained bios in ntfs_write_cb() lack REQ_SYNC and
  blk_plug
- [Medium] ntfs: ntfs_write_cb() allocates second fs_bio_set bio before
  submitting prev
- [Low] ntfs: extra bio_alloc() bvec demotes aligned runs in
  ntfs_write_cb()
--

commit 473feccc301327965a91b3f2c1b25f4f10b4ff5d
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate and write a compression block run by run

This commit allocates clusters for an NTFS compression block across multiple
runs when free space is fragmented, and writes each run with its own chained
bio.

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 688d13239a8fb..657b0c600d148 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c

[ ... ]

> @@ -1431,34 +1479,64 @@ static int ntfs_write_cb(struct ntfs_inode *ni, l=
off_t pos, struct page **pages,

[ ... ]

> +	/*
> +	 * One bio per run, chained so that the runs are written in parallel
> +	 * and waited for once.
> +	 */
> +	done =3D 0;
> +	err =3D 0;
> +	prev =3D NULL;
> +	for (rl =3D rlc; rl->length && done < bio_size; rl++) {
> +		u32 run_size =3D min_t(s64, bio_size - done,
> +				     ntfs_cluster_to_bytes(vol, rl->length));
> +
> +		bio_pos =3D ntfs_cluster_to_bytes(vol, rl->lcn);
> +		bio =3D bio_alloc(vol->sb->s_bdev,
> +				DIV_ROUND_UP(run_size, PAGE_SIZE) + 1,
> +				REQ_OP_WRITE, GFP_NOIO);

[Severity: Low]
Does unconditionally adding 1 to DIV_ROUND_UP(run_size, PAGE_SIZE)
over-allocate bio vectors for page-aligned runs?

When done is page-aligned (always true on the first run and on 4 KiB-cluster
volumes), a 16 KiB run asks for 5 vectors instead of 4, exceeding
BIO_INLINE_VECS and bypassing the fs_bio_set per-CPU cache.  A 64 KiB block
similarly asks for 17 vectors instead of 16, stepping up to biovec-64.

Using DIV_ROUND_UP(offset_in_page(done) + run_size, PAGE_SIZE) gives the
exact count.

> +		bio->bi_iter.bi_sector =3D ntfs_bytes_to_bio_sector(bio_pos);

[ ... ]

> +		if (prev) {
> +			bio_chain(prev, bio);
> +			submit_bio(prev);
> +		}
> +		prev =3D bio;
> +	}

[Severity: Medium]
Can allocating the next bio from fs_bio_set while prev is still unsubmitted
deadlock under memory pressure?

bio_alloc_bioset() requires callers using __GFP_DIRECT_RECLAIM (included in
GFP_NOIO) to submit any previously allocated bio before allocating another
from the same pool.  fs_bio_set only reserves BIO_POOL_SIZE (2) entries and
has no rescuer.

Under memory pressure, two concurrent compressed writes on a fragmented vol=
ume
can each pin one reserve entry in prev and then block indefinitely in
mempool_alloc() on the next iteration, starving writeback paths such as
ntfs_mft_writepage() that also allocate from fs_bio_set.

Submitting each bio immediately with an atomic completion counter, or trying
GFP_NOWAIT when prev is non-NULL and falling back to submit_bio_wait(prev)
before retrying with GFP_NOIO, avoids holding two unsubmitted bios.

> +	if (prev) {
> +		int wait_err =3D submit_bio_wait(prev);
> =20
> -	err =3D submit_bio_wait(bio);
> -	bio_put(bio);
> +		bio_put(prev);
> +		if (!err)
> +			err =3D wait_err;
> +	}

[Severity: Medium]
Should the chained bios submitted in the loop carry REQ_SYNC and be wrapped
in a blk_plug?

Previously, submit_bio_wait() set REQ_SYNC on the single bio covering the
block.  Now, bio_alloc() passes only REQ_OP_WRITE, so runs submitted via
submit_bio(prev) lack REQ_SYNC while the caller waits for all of them holdi=
ng
inode_lock(vi) and the compression block's folio locks.

Without REQ_SYNC, those writes are throttled by blk-wbt and lose direct iss=
ue
on busy multi-queue devices in blk_mq_submit_bio().

Also, neither ntfs_file_write_iter() nor ntfs_compress_write() plugs the
block layer, so submitting each run without blk_start_plug() /
blk_finish_plug() dispatches them individually instead of batching.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-co=
mpress-fix-v3-0-bb0a356aa6e2@proton.me?part=3D1
