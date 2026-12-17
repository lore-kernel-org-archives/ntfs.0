Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508094;
	b=gCdRB5q0rzcoFtz9GNxgTUQCiaUiDzgh9NOBL5pD3mnwq0Rm8xrV5SGA2j5Vp+Dsy7cH
	 JJYlVnkdmuo8ih+n9Z2GUgusUYN6uh3/c0z/AGJQctTo4JabSsInG+0ijWgRHvuauQOvx
	 RMyKYvh5mDtQXuWTBcpZl7IzB2Mh7KXRLtGgGDxcgDgrUZ0onLJ7HATyfWXP28o655X1m
	 iBYPJKdKW8zU3mklTMC5e035bVBa0CEWd65Cm1bdqYnvQfaPz+/QRhC2tK+QK76J/8Z94
	 9QjYQiGsT8TMxunYRJlkD8YDz/2qw3QOpFrU8x7vblwYw+7CkOdM/wdgxbeVCA77+cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EEuY9kuLwcHcy238l6+Xl13y4A6NpggMM9fZ5Rh59BI=;
	b=rUMB+AoEznYCE0DPdpVJC7OT3CnNOIOwXYmz1qmhMafKOwOhzlG5AK2l4Hf7V8Xo/XV7
	 URWQnpsPfGlQ6eQk5RYLeaXvSeIs+JZfVQ3H2NvuYwxfSRNSRJX0PFOvo316Uwcrv3f4g
	 N76YCy6qVhjVXcndD5nfqHxWNKmEKF8XrKojK8Ph/sKrpXNkXexohdonVNBWBAH5aWsVY
	 iF6hP/5naQowiIo/wo/F9Y8l/IWiQaj+c3lphNeQHznlAl5J0OhgL9aZMi1u96IorW3X8
	 4Mtsr92rKB2H0VhuHr7NcsjRaFOkwG2+HEJIeaqEs8pw33YNky57GxWSo3k84TyH+dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEZQyG6h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF11606A31D
	for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 11:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEZQyG6h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5FC51F00936;
	Thu, 17 Dec 2026 11:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508093;
	bh=EEuY9kuLwcHcy238l6+Xl13y4A6NpggMM9fZ5Rh59BI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lEZQyG6h3GnAgk5dkFKP7yMf1AGxfWUMpcBTN30HT28ntdkLsV19MddNbwViEc2TT
	 Gqb8PHJjz3sT+L0MO6QDHQUynMCen6NYZFnCvpzfO83z28hZjQiQ4hzQHsSfOim1Tf
	 AkVBSrj+RqO1kYGddJKl30SYvGGu1BxLCUOujrg4iiSTjcMcpnnT/7tngKDoLioEYJ
	 T86MiEuEn2njrJn8a4tmKgnoxDnLUSDkRMsGwndeU5w/lu9q8QLVtTs1c1NbZ/tyzQ
	 NQTOAD8Q37PzYSqIl/zvCYiZQQe4rFdOvWi/1mn43psTA64r9tBrcdaJrJ7DMW+Aaa
	 R6wH7oPoSrvPA==
Message-ID: <sashiko-outbox-275154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: fix bio sector and length for unaligned
 synchronous attribute writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyungjae Lee" <holyting07@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261217113513.568-1-holyting07@gmail.com>
References: <20261217113513.568-1-holyting07@gmail.com>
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
Date: Thu, 17 Dec 2026 11:48:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unaligned sync bio I/O in
  __ntfs_inode_non_resident_attr_pwrite()
--

commit 243bad37e0eb646425a43659a9a31c24db570044
Author: Kyungjae Lee <holyting07@gmail.com>

ntfs: fix bio sector and length for unaligned synchronous attribute writes

This commit updates the synchronous write path in
__ntfs_inode_non_resident_attr_pwrite() to derive the VCN, cluster offset,
and bio length from the byte position folio_pos(folio) + offset instead of
the start of the folio.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..1e94056836578 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -4022,7 +4022,8 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(st=
ruct inode *vi,
>  		if (sync) {
>  			struct ntfs_volume *vol =3D ni->vol;
>  			s64 lcn, lcn_count;
> -			unsigned int lcn_folio_off =3D 0;
> +			u64 wpos =3D folio_pos(folio) + offset;
> +			unsigned int lcn_folio_off =3D wpos & vol->cluster_size_mask;
>  			struct bio *bio;
>  			u64 rl_length =3D 0;
>  			s64 vcn;
> @@ -4030,9 +4031,9 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(st=
ruct inode *vi,
>  			int bio_err;
> =20
>  			lcn_count =3D max_t(s64, 1,
> -					  ntfs_bytes_to_cluster(vol, attr_len +
> +					  ntfs_bytes_to_cluster(vol, lcn_folio_off + attr_len +
>  								vol->cluster_size - 1));
> -			vcn =3D ntfs_pidx_to_cluster(vol, folio->index);
> +			vcn =3D ntfs_bytes_to_cluster(vol, wpos);
> =20
>  			do {
>  				down_write(&ni->runlist.lock);
> @@ -4052,11 +4053,6 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(s=
truct inode *vi,
>  				}
>  				up_write(&ni->runlist.lock);
> =20
> -				if (vol->cluster_size_bits > PAGE_SHIFT) {
> -					lcn_folio_off =3D folio->index << PAGE_SHIFT;
> -					lcn_folio_off &=3D vol->cluster_size_mask;
> -				}
> -
>  				bio =3D bio_alloc(vol->sb->s_bdev, 1, REQ_OP_WRITE,
>  						GFP_NOIO);
>  				bio->bi_iter.bi_sector =3D
> @@ -4064,8 +4060,10 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(s=
truct inode *vi,
>  							lcn_folio_off);
> =20
>  				length =3D min_t(unsigned long,
> -					       ntfs_cluster_to_bytes(vol, rl_length),
> -					       folio_size(folio));
> +					       ntfs_cluster_to_bytes(vol, rl_length) -
> +					       lcn_folio_off,
> +					       folio_size(folio) - offset);
> +				lcn_folio_off =3D 0;
>  				if (!bio_add_folio(bio, folio, length, offset)) {

[Severity: Medium]
Can this submit an unaligned bio when offset is not aligned to the device
logical block size?

On a 4Kn device, ntfs_index_lookup() still allows 512-byte index blocks
and VCNs when vol->cluster_size > icx->block_size.  Synchronous writeback
via ntfs_inode_sync_filename() -> ntfs_ib_write() at a non-4K-aligned
offset then fails bio_unaligned() in blk_mq_submit_bio() with -EIO.

For sub-512-byte writes where ntfs_inode_attr_pwrite() forces sync =3D true
(such as 1-byte $BITMAP updates in ntfs_ibm_modify() when i_nlink is 0),
ntfs_bytes_to_bio_sector() also drops the low 9 bits of lcn_folio_off
while bio_add_folio() passes the unaligned offset and length.

Since non-full-page writes already read and lock the entire folio before
memcpy_to_folio(), rounding the bio start offset down to vol->sector_size
before computing wpos, lcn_folio_off, lcn_count, and length would keep
bi_sector, bi_size, and the folio offset aligned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217113513.568-=
1-holyting07@gmail.com?part=3D1
