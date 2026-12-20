Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735662;
	b=kzTq+Kduj+3GwjbNNKr7qIPumpyrzRsyyD108HeSr22QYCfS8TJr67jw8JEYG+dpYu2x
	 ZidPoKxyIcSsqzMfrggNJX+JW2jlzJbFCmtbyuNkh0KILvXFNtselkhB3c3PXYH12XhN/
	 L0Fn86eAA4rJDfitzVBSDSCFTKPjD9U+tCOtXZI0aPK8GiSzWZVzu+VzbeavMmB98P6IE
	 ltU35gnq5d/WjfH1T8Ti1vf915AU3bEjxVyKYzePKx17I1zbSbs7LTMwcIwtq9Rveah4W
	 bgzXLrkvhLoVEUMSTZGm37m+4LYwiOGyY50BRSVQn3sUhcmQLkGSYmJJ3GR72lMhCYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6FcAFqpIxGkafv788Q01NxYJg72MEH5r21O1GijlXAo=;
	b=HFYNjrRdHI7ao/r7v+gPWJP/8jSEa7wdovjXvJUdiS92vMy+3OetHCEjWS1rjmsKq7FA
	 KxZk0nCeq4gQeCQMnFTCWzMd9H2sxlrDfCw8GsfX3z1bMbSxpfGnOs+xpk8XOl3vbGdSe
	 EPCBwAwbIKmWYa/mzRvMh05EOqVK0GZX02yNMcmrGkNfqziarPkrdqIKMrWYClYg18hAQ
	 em2mMtfhFbJtiClsz4qRyC+U2An6M4hqQ4D6krZEf+ATNQYUFcqC3z/cfU/zzDhSFSQN2
	 KRjgrIMmSoDe3umtNY2/WT7CP/mn47Xbts5ZhLKTbOnydmOBScy8rRQgZGcd2zQoVUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sj51zCxu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4164D606A31A
	for <ntfs@lists.linux.dev>; Sun, 20 Dec 2026 03:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sj51zCxu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAABB1F000D9;
	Sun, 20 Dec 2026 03:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797735661;
	bh=6FcAFqpIxGkafv788Q01NxYJg72MEH5r21O1GijlXAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sj51zCxu+8rVTqUTn4T1dNmO8fHNCxEWr8xGD0r+B2RIzyr6rPkqc34mS7UxeQUbg
	 4ot3s74OJ1ca6FTxIUn0Hf0uuX9mffbuUUBN+sknGUtcQU1781M5cUd6wbfJ99777I
	 RU0i1vNjwQWApFUXL+anm8jHlICEuUAiysR1Ey2/oeG3UBbvzDyK/DYG7BXmQMQIJ+
	 /o0ji5r5O8VdNYFfBMjSV4Ha3V5rkJff8cT8afK1e2bjxfINouaXepZNGePC0J629N
	 M8Ogs9DF6oKvVYa84vyQHiCmYvsmj2ZJt28bxB9zP2w5dDf7S+sWTKxenDo/jNZkqL
	 Q2LwXQ5zN7myg==
Message-ID: <sashiko-outbox-280066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: do not write a compression block past its
 allocated clusters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyungjae Lee" <holyting07@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261220024716.399508-1-holyting07@gmail.com>
References: <20261220024716.399508-1-holyting07@gmail.com>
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
Date: Sun, 20 Dec 2026 03:01:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ntfs: non-atomic allocation loop in ntfs_write_cb() causes
  mutual ENOSPC
- [Medium] ntfs: per-piece ntfs_cluster_alloc() loop amplifies lock and
  scan overhead
- [Medium] ntfs: synchronous submit_bio_wait() per run amplifies
  fragmented write latency
- [Low] ntfs: ntfs_write_cb() works around broken non-contiguous cluster
  allocator
--

commit 4d3fd8abbd26d5ea3390b835defb439bb4d47a45
Author: Kyungjae Lee <holyting07@gmail.com>

ntfs: do not write a compression block past its allocated clusters

This commit changes ntfs_write_cb() to loop calling ntfs_cluster_alloc()
until all clusters for a compression block are allocated, and then writes
each allocated run with its own bio.

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 688d13239a8fb..5b06e1950228a 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c

[ ... ]

> @@ -1431,34 +1432,63 @@ static int ntfs_write_cb(struct ntfs_inode *ni, l=
off_t pos, struct page **pages,
> =20
>  	new_length =3D ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->clust=
er_size));
> =20
> -	rlc =3D ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
> -			false, true, true);
> -	if (IS_ERR(rlc)) {
> -		err =3D PTR_ERR(rlc);
> +	/*
> +	 * A contiguous request comes back shorter when the next cluster is in
> +	 * use.  Ask again for the rest, and write each run on its own, never
> +	 * past the clusters allocated here.
> +	 */
> +	rlc =3D kvcalloc(new_length + 1, sizeof(*rlc), GFP_NOFS);
> +	if (!rlc) {
> +		err =3D -ENOMEM;
>  		goto out;
>  	}
> -
> -	bio_lcn =3D rlc->lcn;
> -	bio_pos =3D ntfs_cluster_to_bytes(vol, bio_lcn);
> -	bio =3D bio_alloc(vol->sb->s_bdev, DIV_ROUND_UP(bio_size, PAGE_SIZE),
> -			REQ_OP_WRITE, GFP_NOIO);
> -	bio->bi_iter.bi_sector =3D ntfs_bytes_to_bio_sector(bio_pos);
> -
> -	for (i =3D 0; bio_size; i++) {
> -		unsigned int len =3D min_t(unsigned int, bio_size, PAGE_SIZE);
> -
> -		if (bio_add_page(bio, ws->pages[i], len, 0) !=3D len) {
> -			err =3D -EIO;
> -			bio_put(bio);
> +	rlc[0].vcn =3D new_vcn;
> +	rlc[0].lcn =3D LCN_RL_NOT_MAPPED;
> +	for (got =3D 0, nr_runs =3D 0; got < new_length; ) {
> +		piece =3D ntfs_cluster_alloc(vol, new_vcn + got, new_length - got,
> +					   -1, DATA_ZONE, false, true, true);
> +		if (IS_ERR(piece)) {
> +			err =3D PTR_ERR(piece);
>  			goto free_rlc;
>  		}
> -		bio_size -=3D len;
> +		for (run =3D piece; run->length && got < new_length; run++) {
> +			rlc[nr_runs++] =3D *run;
> +			got +=3D run->length;
> +		}
> +		kvfree(piece);
> +		rlc[nr_runs].vcn =3D new_vcn + got;
> +		rlc[nr_runs].lcn =3D LCN_RL_NOT_MAPPED;
> +		rlc[nr_runs].length =3D 0;
>  	}

[Severity: Medium]
Can concurrent compressed writes mutually fail with -ENOSPC when enough
free clusters exist for at least one writer to succeed?

ntfs_file_write_iter() only holds the per-inode inode_lock(), so two
threads writing to different compressed files execute this loop
concurrently.  Each ntfs_cluster_alloc() call drops vol->lcnbmp_lock on
return while partial allocations stay held in rlc.

With 18 single-cluster free runs and two 16-cluster writes:

CPU0                              CPU1
ntfs_write_cb()                   ntfs_write_cb()
  ntfs_cluster_alloc(16) -> 1
                                    ntfs_cluster_alloc(16) -> 1
  ... (2 more each; free_clusters =3D=3D 12) ...
  ntfs_cluster_alloc(13)
    free_clusters < 13  <-- -ENOSPC
                                    ntfs_cluster_alloc(13)
                                      free_clusters < 13  <-- -ENOSPC

Both writers fail and roll back even though 18 free clusters were
available.

[Severity: Medium]
Does repeating ntfs_cluster_alloc() up to 16 times per 64 KiB compression
block introduce a scalability regression on fragmented volumes?

Each iteration takes vol->lcnbmp_lock, allocates a PAGE_SIZE buffer via
kvzalloc() just to copy one run and kvfree() it, and passes
start_lcn =3D -1, which re-scans up to a full 4 KiB bitmap page in
max_empty_bit_range() under vol->lcnbmp_lock and folio_lock.

When data1_zone is full, every iteration also re-scans data1_zone before
switching to data2_zone.  Under concurrent writes, this stalls other
volume allocators on vol->lcnbmp_lock and adds an extra kvcalloc() and
copy even on the unfragmented path.

[Severity: Low]
Should this fix non-contiguous allocation in ntfs_cluster_alloc() instead
of working around it with a retry loop in ntfs_write_cb()?

In ntfs_cluster_alloc(), when has_guess is set and the next cluster is in
use with is_contig =3D=3D false, the loop breaks out and abandons the rest =
of
the 4 KiB bitmap page:

fs/ntfs/lcnalloc.c:ntfs_cluster_alloc() {
    ...
			if (has_guess) {
				if (*byte & bit) {
					if (is_contig =3D=3D true && prev_run_len > 0)
						goto done;

					has_guess =3D 0;
					break;
				}
			}
    ...
}

Leaving that unfixed keeps spurious -ENOSPC on fragmented volumes for
other non-contiguous callers.  The caller-side loop also appends pieces
without coalescing adjacent LCN runs freed between iterations, producing
redundant mapping-pair entries and extra bios.

[ ... ]

> +	for (run =3D rlc, done =3D 0; done < (u32)bio_size; run++) {
[ ... ]
> +		err =3D submit_bio_wait(bio);
> +		bio_put(bio);
> +		if (err)
> +			goto free_rlc;
> +		done =3D run_end;
> +	}

[Severity: Medium]
Why wait synchronously with submit_bio_wait() inside the per-run loop
instead of chaining the bios?

ntfs_write_cb() runs in the write() path while holding inode_lock() and
up to 16 locked folios.  Waiting per run serializes up to 16
queue-depth-1 I/O round-trips per 64 KiB compression block on a
fragmented volume, amplifying write latency and lock hold times.

Since each run targets a disjoint LCN range from disjoint offsets of
ws->pages, the bios could be chained with bio_chain() and submitted with
submit_bio(), waiting once at the end as ntfs_bdev_read() does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220024716.3995=
08-1-holyting07@gmail.com?part=3D1
