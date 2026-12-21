Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838506;
	b=JWEMvg8gtbbxFvR4jKo6UpV71YPsolkYcKQWvifKDWkycZ1VShqt7N8N+nTsWXd6htsG
	 NDW0LfwCviZivr5VAR1kvynShC1NKhManvw7+6Gxnm6oT7UoPYf+pt7JW1Rk1EaPAgj3r
	 AHd8HIbRqu4ng3wlsm9Q4JURFNQmUmtLO0K8xqK19CqNKQAJtoOm6mkj4/X83ZLOiqshb
	 SqRTK5/mjesEMC9F4+eO9syaBcQdyrvGyuRwRP7ke6wE0739sVFV/Jb4AmWwj9DICEdfb
	 PgPfrhb307AOvcFXO05c/Ng8+9QCBs1NRXfIKnicaWPPwRuf5Uzm1VD+/FfXNyEwYAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QUtYxHXs9SdgnvCxSahhgyVHjg/HfDB+/ZpvnzPcuhw=;
	b=L3Uvl+zVRl8Zzfq9sqfjZ8AWYa8w0C2VCntz8fQuaF1BgynoPwovlUyPuWpe9yuQBGAS
	 HzAqlcY/Iw1DydBW72wqpALY7b5i2HOnehqWsZ0rkx63sm6t+zCh1vH5DIVREgG12MGmX
	 BgMtOMr2cdfVverArNYaFsicgChEyCDZEV+dZtz1lYsHShRGqMVtSgOciaoUT1BE9846H
	 4qr8yBWozvvZJpDsQJTd3b7p/RzKmzp76B/4vXCjtAvOXp6bJngSlIHIUljFsBu2zj92A
	 wCN8BlWKs8KoLyMJXqNGuTxCL3PLcBfAbjCp5PIDc9anpHDuCCgvc8Rblkl4SuYICCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6f8USpT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46361606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 07:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6f8USpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEDED1F000D9;
	Mon, 21 Dec 2026 07:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838505;
	bh=QUtYxHXs9SdgnvCxSahhgyVHjg/HfDB+/ZpvnzPcuhw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S6f8USpToMvGuaXpnmg5UctPDdh2MBh0sk8MzM8oB0Jb6hTKTpnT4Jk1E29lY/gEU
	 GRIKtisgSxS10ObGwZG/hrmYqN3l+pcfKK1vTKaXJduqiorhXOoSEF7b98l/a573eq
	 x2rWBXEaUsi7hs5Q34OGscC04qCwP6KGJygKsFbX3MgXxL96DvSTwzvbCkGv5n6f9u
	 KHtlgTRdovqFcrHoFHQCjixTF0c7s02j2G67Yyyhfen7EwYDSMLoMzs+AZ8p0aOj4V
	 HsrQ/YrNS+BHtrm2Wav5TQkZwMvD/f6OAcb0mfh05EfSrx8TKwGfKYUcbOYYekp/kf
	 /Do/buxLmBf5A==
Message-ID: <sashiko-outbox-281110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 8/9] ntfs: keep the old compression block until the
 new one is in place
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-b4-ntfs-compress-fix-v5-8-517df975741c@proton.me>
References: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
 <20261221-b4-ntfs-compress-fix-v5-8-517df975741c@proton.me>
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
Date: Mon, 21 Dec 2026 07:35:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unclamped hole length in ntfs_rl_punch_hole_keep_dst()
  corrupts runlist
--

commit a0d83e1f394e04253d23e49fe6c9dbcc9b7b62a0
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: keep the old compression block until the new one is in place

This commit adds ntfs_attr_replace_clusters() and
ntfs_rl_punch_hole_keep_dst() to replace a compression block's clusters
in the runlist and mapping pairs under a single hold of the runlist lock,
freeing the old clusters only after the update succeeds.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 3ba1b9f87e870..573a15520ad4f 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6036,6 +6036,104 @@ int ntfs_non_resident_attr_collapse_range(struct =
ntfs_inode *ni, s64 start_vcn,

[ ... ]

> +int ntfs_attr_replace_clusters(struct ntfs_inode *ni, s64 vcn, s64 len,
> +			       struct runlist_element *new_rl, bool *keep_new)
> +{

[ ... ]

> +	old_rl =3D ni->runlist.rl;
> +	old_count =3D ni->runlist.count;
> +	if (!old_rl || !ntfs_rl_find_vcn_nolock(old_rl, vcn)) {
> +		err =3D -EIO;
> +		goto unlock;
> +	}
> +
> +	rl =3D ntfs_rl_punch_hole_keep_dst(old_rl, (int)old_count, vcn, len,
> +					 &punch_rl, &new_count);

[Severity: Medium]
Can ntfs_attr_replace_clusters() corrupt the runlist and later cause an
out-of-bounds read when vcn + len extends past the end of old_rl?

ntfs_attr_replace_clusters() only checks that vcn is present in old_rl
and passes the unclamped len and ni->runlist.count to
ntfs_rl_punch_hole_keep_dst().  That helper clamps end_vcn to the end of
dst_rl, but still uses the unclamped len for the hole:

fs/ntfs/runlist.c:ntfs_rl_punch_hole_keep_dst() {
    ...
	end_vcn =3D min(start_vcn + len - 1,
		      dst_rl[dst_cnt - 2].vcn + dst_rl[dst_cnt - 2].length - 1);
    ...
	hole_rl[0].vcn =3D start_vcn;
	hole_rl[0].length =3D (s64)len;
    ...
}

On a crafted NTFS image whose compressed $DATA attribute has a
block-aligned allocated_size but highest_vcn =3D=3D 0 and a single 1-cluster
run, ntfs_mapping_pairs_decompress() and ntfs_attr_map_whole_runlist()
skip their highest_vcn checks and mark the 1-cluster runlist fully mapped.

Writing a full compression block at offset 0 then punches a 16-cluster
hole ahead of the LCN_ENOENT terminator at VCN 1.  Merging new_rl in
ntfs_rl_insert() computes the trailing hole length from the terminator
VCN, producing a negative length or a zero-length LCN_HOLE.

A later extending write in ntfs_non_resident_attr_expand() stops at that
zero-length entry and reallocates ni->runlist.rl smaller than
ni->runlist.count, so the next ntfs_attr_replace_clusters() passes an
oversized dst_cnt and reads dst_rl[dst_cnt - 1] out of bounds.

Clamping hole_rl[0].length to end_vcn - start_vcn + 1 in
ntfs_rl_punch_hole_keep_dst() and validating that vcn + len fits within
old_rl in ntfs_attr_replace_clusters() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-co=
mpress-fix-v5-0-517df975741c@proton.me?part=3D8
