Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011030;
	b=Tbh+bMbbogrjzFt6KEVJSIMLi+Yp2bbrs/N+bcXsV/MoFSlprFsvIptdCZcWlpMIvNMI
	 AgZqzwQuB0q1h7nAvvgFyCMu/IFgDueLrCuV6mHPIjrCTpkKBNGRavt/nkx7sSmikNERj
	 WqSD9FGw5mbfOwVHQaFd89D0/vZLbFCkK5wlIzg83hYbj7anu2xorC0IxXOoKijNhNxvE
	 Liw4CUgMDmKPNrp5IaEgsg+kCZI8Jq5inmG8/wciq0AC0FVLTMe4IxH2ruGlym/YV9llF
	 we526NC371wKK0x4reXSUfI8B0uVZUlwAxiFpcCWv36az4EPK9PHey/kVScOdXMoIlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rbnR5cCt4uC8SwPQEQTnMr/6AZpTLpLtXIZl2vXhcQI=;
	b=lA1QIcupuT2f6p/docJp5GSeD1wR79etS2axtOhvM9cwCM9f2szp8pmE/+X8M4f3n0nW
	 hrQcl08bwTUsyWAZ12HViPsGIe05sQPI5KTcPXDOnLpJNso2YLc6Ly1p1iC9US0TfmFLZ
	 sBhU6806te0MNSQfELMqQ6UF8aHzi8fk9XBEQLqnyH59VxUrTzApnOXGRxe57tresTCbw
	 JGiiWEmA4wfswq7YUUdKE/QmLvZxppNvQ+Zu66PAiDNDLx8AmEMJdk0W/Oyu9PigrRPYR
	 cMLPiV0X5prZy7KaySP6iDQmrQkQuGoUC9PoRrlC39YFo+pKiuo2oFV31FSfceI922Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGvNDhwo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C83606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGvNDhwo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213D01F000D9;
	Wed, 23 Dec 2026 07:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798011030;
	bh=rbnR5cCt4uC8SwPQEQTnMr/6AZpTLpLtXIZl2vXhcQI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iGvNDhwohvAV4tn4fVJK+2Tkev4ojgrnboIF83ZJD0PdVb4VNLD2ZiGxK48A5eWM0
	 2353YSiTiy0Hk/L3wdCLUAaI5trnNzNASNdK6PqjCPZlN3ZZjqeFJl4G266TS/+gSa
	 zydBSlk0YjGBjR59PAasjUB7ouuks7Xt8PQOOPCHqPQ1A8xIRj3ELis1dxPzhZjiQ7
	 h1zbwbkEUgFj6LFR9tJj2WNsMTYdsL6B+CCVc0ff17KmXDPb28SsRxkqRckLdjNv3H
	 Fd12Zj8rbSY9rHG1a3V+j9Kz8JOK8Sekd5lUPUI5yWXdlycGetqeTQtQjJD4+wMA+k
	 8IEYbBE4ODMVg==
Message-ID: <sashiko-outbox-285730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/10] ntfs: read compression units without the block
 device page cache
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223071424.2567274-2-baolin.liu@linux.dev>
References: <20261223071424.2567274-1-baolin.liu@linux.dev>
 <20261223071424.2567274-2-baolin.liu@linux.dev>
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
Date: Wed, 23 Dec 2026 07:30:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: compressed file reads misclassified as REQ_META via
  ntfs_bdev_read()
- [Low] ntfs: flush_kernel_vmap_range() called needlessly on sparse
  compressed blocks
--

commit 92dbb5013db5d2f60ebb15aacdec1e5f829216a2
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: read compression units without the block device page cache

This commit switches ntfs_read_compressed_block() from reading via the
block device page cache to ntfs_bdev_read(), reading contiguous clusters
in a single call under a NOFS scope and flushing the compression
terminator from the vmalloc buffer.

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 688d13239a8fb..7d8783f3f832b 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c

[ ... ]

> @@ -658,22 +661,20 @@ int ntfs_read_compressed_block(struct folio *folio)
>  			goto map_rl_err;
>  		}
> =20
> -		page_ofs =3D ntfs_cluster_to_poff(vol, lcn);
> -		page_index =3D ntfs_cluster_to_pidx(vol, lcn);
> -
> -		lpage =3D read_mapping_page(sb->s_bdev->bd_mapping,
> -					  page_index, NULL);
> -		if (IS_ERR(lpage)) {
> -			err =3D PTR_ERR(lpage);
> +		clusters =3D min(rl->length - (vcn - rl->vcn), start_vcn - vcn);
> +		bytes =3D ntfs_cluster_to_bytes(vol, clusters);
> +		/* Compression writes use BIOs and do not update the bdev cache. */
> +		nofs_flags =3D memalloc_nofs_save();
> +		err =3D ntfs_bdev_read(sb->s_bdev, cb_pos,
> +				     ntfs_cluster_to_bytes(vol, lcn),
> +				     bytes);
> +		memalloc_nofs_restore(nofs_flags);
> +		if (err) {
>  			mutex_unlock(&ntfs_cb_lock);
>  			goto read_err;
>  		}
> -
> -		lock_page(lpage);
> -		memcpy_from_page(cb_pos, lpage, page_ofs, vol->cluster_size);
> -		unlock_page(lpage);
> -		put_page(lpage);
> -		cb_pos +=3D vol->cluster_size;
> +		cb_pos +=3D bytes;
> +		vcn +=3D clusters;
>  	}
> =20
>  sparse_cb:

[Severity: Medium]
Should compressed user file data reads be tagged with REQ_META?

ntfs_bdev_read() hardcodes REQ_OP_READ | REQ_META | REQ_SYNC, whereas
read_mapping_page() previously issued normal data reads without REQ_META.
Because bio_issue_as_root_blkg() treats REQ_META IOs as root metadata,
compressed file reads now bypass blk-throttle io.max limits and preempt
normal synchronous reads under BFQ.

Passing the op flags or adding a data-read helper without REQ_META would
preserve normal cgroup throttling and I/O scheduling for compressed reads.

> @@ -681,9 +682,16 @@ int ntfs_read_compressed_block(struct folio *folio)
>  	if (rl)
>  		up_read(&ni->runlist.lock);
> =20
> -	/* Just a precaution. */
> -	if (cb_pos + 2 <=3D cb + cb_size)
> +	/*
> +	 * The terminator ends the compressed data for the decompressor.  The
> +	 * next compression block is read into this buffer with DMA, so write
> +	 * this store back first: on architectures with aliasing caches, a
> +	 * line left dirty here could be written over the data read afterwards.
> +	 */
> +	if (cb_pos + 2 <=3D cb + cb_size) {
>  		*(u16 *)cb_pos =3D 0;
> +		flush_kernel_vmap_range(cb_pos, 2);
> +	}

[Severity: Low]
Does this need to write the terminator and call flush_kernel_vmap_range()
for sparse compression blocks?

When a compression block starts at or past i_size, or hits LCN_HOLE on
its first cluster, execution reaches sparse_cb with cb_pos =3D=3D cb.  The
sparse branch below then drops ntfs_cb_lock and zeroes the pages without
reading the compression buffer, so the write and flush are unused.

On aliasing-cache architectures such as MIPS r4k SMP, each unnecessary
flush_kernel_vmap_range() triggers a synchronous cross-CPU broadcast IPI.
Guarding this block with cb_pos > cb (or moving it into the compressed
branch) avoids the extra flush.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223071424.2567=
274-1-baolin.liu@linux.dev?part=3D1
