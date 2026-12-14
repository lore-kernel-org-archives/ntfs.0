Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234745;
	b=hJLWQaZerOgkxBU5nX4t508KX7ezGWpDyefpUQWKLaRH2jtUnl7AlGKNUKLxJjC1hqKa
	 3KbmksYT5ZUfAf72PyUE3Bxm16RgzmyxKYfZ3q9BPPgnImhmpyJdTssf5SFnVW/CyMiqd
	 IYcqEKpJHFQJhBPrW5SO6A2jTdfi069j/5o5o+DQ8RwOiKZTiXxSoE2CSYuYvNdP4C2t9
	 1M/AeA3onYKC8DjzEa4Z4Jss45XmG9kvZCmwm8t2p+gFtwrjX4jCDlcS8BVoKadiIxMza
	 kwzTQcwP+sZ5z3M5CLgh75APdKUEUeRGsrJ2pkj2B59y/yjSUM/16G/Tzf+OUX21KWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hQe1Amwdt7J8zxn/udrkgueDuDXtJ9athEqhPQhi1D0=;
	b=mUIy+KBg9F5jQBHvtjG6T8PG7SUANobIC50OHIxJffZ+bNsGogcCzjGYDOwTkLPcJMni
	 oq4mo0Fuziclsd0HYOTLDa0BsOkstkiAB2GjfUvM+kfyziH0vPjW8UmlRyPPx5bg8SjXw
	 +YvOBgqCI0TMd7EURm6+RpXZgUQBNKYQlfmnViDEfH/9u/cpjgZRWrWVlk1+s8NX4cBGc
	 +GncrcDWAzKKQgltvU4Dy8SuyfNUR37jJd5uK93Q/3um7fcMWtThED2Lj1Oa4NoPDmXk2
	 wCqaQEcmgyNGW1QTuFYfNYVqatyKFtkCYS4r5i1seB8nPz5hq1JU0yfdwEAyINZ6Bfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYWlwcCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC4C606A327
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 07:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYWlwcCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B901F01563;
	Mon, 14 Dec 2026 07:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234745;
	bh=hQe1Amwdt7J8zxn/udrkgueDuDXtJ9athEqhPQhi1D0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VYWlwcCETbToyru8gSpA6OPzYBtf9ox7c/9BDzt5dpUIJZj7KpY6oa6qxLmQk1An3
	 zDX7U/ZsiJoYBswta/7Plllt0bI9ezX/mqcYpt+R3DBUC2MY0Sx6xAB2e4hvCSsMm1
	 imOcvOmO3MNnz/4Hf6nH0lWPL2o9RnV/WhJhKZQo3dInzPnFzWOrkPGoFWUw82MVvm
	 f4/q0hFdkMNkonPZMbjldTrTe1j88BVnKef4mSFh0wjks8jh7ch8BQLBGSHhWv43sV
	 e2F3+pWl8HOxr51/y1RWS+PdVnfayV6H1Uw/oPBZ2EA888nQXVbGZGnG42cNfEdsT6
	 xaUbINZ3OuIag==
Message-ID: <sashiko-outbox-268034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/9] ntfs: read compression units without the block
 device page cache
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261214072818.1026045-2-baolin.liu@linux.dev>
References: <20261214072818.1026045-1-baolin.liu@linux.dev>
 <20261214072818.1026045-2-baolin.liu@linux.dev>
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
Date: Mon, 14 Dec 2026 07:52:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ntfs: missing flush_kernel_vmap_range() in
  ntfs_read_compressed_block()
--

commit 0998dfb634f3373223ec70282cddfa8a71c63058
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: read compression units without the block device page cache

This commit switches ntfs_read_compressed_block() from the block device
page cache to reading contiguous clusters directly into the compression
buffer with ntfs_bdev_read() under a NOFS scope.

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 688d13239a8fb..64a6b0841b093 100644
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

[Severity: High]
Does ntfs_compression_buffer need flush_kernel_vmap_range() before
ntfs_bdev_read() reuses it?

ntfs_compression_buffer is a persistent vmalloc buffer reused across
compression blocks.  After a sparse or compressed block,
ntfs_read_compressed_block() writes the terminator via *(u16 *)cb_pos =3D 0,
leaving a dirty cache line in the vmap alias.

ntfs_bdev_read() submits the vmalloc pages via bio_add_vmalloc_chunk(),
which skips flush_kernel_vmap_range() for reads, and then calls
invalidate_kernel_vmap_range() after submit_bio_wait().  On VIVT and
aliasing-VIPT architectures, that performs writeback-and-invalidate.

That writeback (or eviction during DMA) can overwrite the newly read
cluster data with the stale zero terminator, causing silent corruption or
decompression errors.  Calling flush_kernel_vmap_range() after the
terminator write, or before reading into cb_pos, would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072818.1026=
045-1-baolin.liu@linux.dev?part=3D1
