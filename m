Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849762;
	b=1XqJqRz6oUBWtCEbsS+drOc9Rvgzy5RF0nUpMVFoIJHeIUOB+ROfJQzhchnYI0YF0w1T
	 s3CN+f5fyExepQQZ6C6jYEUZTqwM795NX+Er+OaPFooTDLD+25igcO40NcvqssoRp9bSc
	 mO5rp3ncZHCfeMpT/qgzH2nIAzJYWLTaqY/dN+FQa28fR3gRQj8kbIOgpkJ/WOKbc9h7t
	 cMVq6xli61OFRtiqOva64O85YERCthmCWuFiZKRov5BqjzQRlmGSDwg46W4fiWX7kG+kl
	 Nqk/uv/OWBQZ7kv1HFT+JaNP4BElpAaAMwpGoqjcsI2n6vTpudVhOHkBUNOWM4//KLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849762;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=daLX0ljJdOsh8eIn7eknl4OI6dC4hQ12dBXtwOAoGOM=;
	b=GmFb61aZrzexwcQyPI+0LlzBTQ09xXqIqbMSBD5efg6WY4An9kcDipGWSaYiGpmm9Sw5
	 /BHOmJjBdfwblaYLNsa5qSEn4qhMIVO1Iyk4uvPDPV+inROI0dBrUBQEYQiQ29iQPerU8
	 5jjmr6BLBV4h4L7ay23CkYAMVT7FWh0qHEgk9jVGZsn40ukaUq98U/hRFlcu48SqXrtJQ
	 AElGGZJKqTo3aBEIfzMiqV96oFyBTJedaiVKfTDJe5Rt42OFNuba5Z0+4bTX9TJQ8ImZj
	 fWmo0Q4rxhyFwWpBWV//dKK1rtH7faihLOIjbsFB7otZkJTDjDafjh22mbbytY14qeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJN7iLcY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7E4606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJN7iLcY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B01DD1F000DA;
	Mon, 21 Dec 2026 10:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849761;
	bh=daLX0ljJdOsh8eIn7eknl4OI6dC4hQ12dBXtwOAoGOM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZJN7iLcYSSHdvI8jcryKOXxBjgHHNAza48yfzCEqVGM/NrBTOZvM3Ae+dbHiqd9zL
	 zsDtKsz3/mkGPvjCg5ojOcpHuJJ8on7gRNnQGCQ8FAVjB9EdtSCbvvqqtj+bFA0WQ1
	 fLx8O7H+FaVZ8U+JF5CazbGxrQleNCLOSOueIYCRHtpiLGOzLbbI51z7YRxQqoMM9L
	 S9vDBIF5EKyjXlqJnYaxQqKEqu/gQ5AJsYdJ7uU0dk2di9q93vXHOeEi+cgvWJZTbT
	 910T2TUajQZ3zneker+SUZTaNUQbY4Tf+l3wX9f9v06QwM/YXn3neOrSrl7Ar/Q2XT
	 8U5O6Iuo8Fb7w==
Message-ID: <sashiko-outbox-281497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/10] ntfs: enable large folios for ordinary files
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221100654.1774911-11-baolin.liu@linux.dev>
References: <20261221100654.1774911-1-baolin.liu@linux.dev>
 <20261221100654.1774911-11-baolin.liu@linux.dev>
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
Date: Mon, 21 Dec 2026 10:42:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: full-folio zeroing amplification in
  ntfs_iomap_put_folio_non_resident()
--

commit e6f7fafe36755bf33f81909e476ac6ca730d80ec
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: enable large folios for ordinary files

This commit enables large page-cache folios for ordinary, unnamed
regular-file data streams in ntfs_set_vfs_operations() and documents the
feature in Documentation/filesystems/ntfs.rst.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..a86bde52759b0 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -708,6 +710,14 @@ void ntfs_set_vfs_operations(struct inode *inode, mo=
de_t mode, dev_t dev)
>  		else
>  			inode->i_mapping->a_ops =3D &ntfs_aops;
>  	}
> +
> +	/* Enable large folios only for ordinary, uncompressed data streams. */
> +	if (S_ISREG(mode) && ni->type =3D=3D AT_DATA && !ni->name_len &&
> +	    !NInoAttr(ni) && ni->mft_no >=3D FILE_first_user &&
> +	    !NInoExtendSys(ni) && !(ni->flags & FILE_ATTR_SYSTEM) &&
> +	    !NInoMstProtected(ni) && !NInoCompressed(ni) &&
> +	    !NInoWofCompressed(ni) && !NInoEncrypted(ni))
> +		mapping_set_large_folios(inode->i_mapping);
>  }

[Severity: Medium]
Can enabling large folios cause ntfs_iomap_put_folio_non_resident() to zero
the rest of a 2 MiB folio on every small buffered write?

All three zeroing branches in ntfs_iomap_put_folio_non_resident() zero all
the way to folio_size(folio):

fs/ntfs/iomap.c:ntfs_iomap_put_folio_non_resident() {
    ...
	if (init >=3D start_down && init <=3D end_up) {
		...
		} else  {
			loff_t offset =3D max_t(loff_t, pos + len, init);

			offset =3D offset_in_folio(folio, offset);
			if (offset =3D=3D 0)
				offset =3D folio_size(folio);
			folio_zero_segment(folio,
					   offset,
					   folio_size(folio));
		}
	}
    ...
}

For example, if ftruncate() extends a 4196-byte non-resident file to 2 MiB
(leaving initialized_size at 4196) and a sequential read caches a 2 MiB
folio, repeated 100-byte writes at offset 4096 skip truncation in
ntfs_file_write_iter() because end <=3D old_init_size.

Each small write then zeroes nearly 2 MiB instead of less than 4 KiB,
causing severe CPU and memory bandwidth amplification.  Bounding the
zeroing to the affected sector or write range instead of folio_size(folio)
would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221100654.1774=
911-1-baolin.liu@linux.dev?part=3D10
