Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132190;
	b=jnHoA4PcHeV16dq3tuLedbxRHy2UFx/Kc2tFhc0PG5kByllrsDWyZ1qE1FLquimpIc0K
	 PGIzXicGJAP4cHAAie8mm7TozAsAx5webYi82iCtSi78vj1mzBwGhvf8SQFmPR4KEBpME
	 ePgfGC4zVq9Nj0+XQ6+eA6PuSMDveW1QkgS63AGL9CmayajvOYftW+2U12nrgFWh0M+v7
	 j/N1tF2bnbqsG15hjqnEncMVtxgDpph7rD9ij9lvs20D/RehBvPXvfeBV5TzZtQB+JwUK
	 vCnp5ggHURckZl6BLoYwFlnLGhZzFapa090Nl82ZSmmr8NE5GuTejcZ2PDdZQTNz55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IPTgJWNhjzdArnH2RabTN3AkQMwmSBXo0E5+31xYxA8=;
	b=DK1xmx9alL83hCaz/LBEPSTNT73ArBXMobV4NdZ76/kctH2wo1iW6M43FALoDqZoto0J
	 YwCegNizI/x+C3t0MgDv60FeBpdp2Md5d90IGcedJHI5eWWwCpwQbLqAv+2A+9/RvkJ39
	 UeVaTF+E6pY2PUVNxsRkgvV5K0dzHoJUoOn1WLu08OJLyrKIbJd8qyKVtyyb4qieIAdwe
	 JItmw60agRjhWmka4Q1qj39qbpfh/vqdweRqSN+7snYwKlnrF0SkqF/Qp6BAhGKWwkzez
	 wAVGHR6hn6hh5whexcjRSONy7t8qZk6bNcZnvZ1ykgpv1JY+rx2oPm4SRyA7hi9JTcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjTSWLiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A808606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 17:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjTSWLiZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A19A21F000DC;
	Thu, 24 Dec 2026 17:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132189;
	bh=IPTgJWNhjzdArnH2RabTN3AkQMwmSBXo0E5+31xYxA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UjTSWLiZH6bCSPseAdK7DeTYJie/Fy8aAOlzc9KSkdZaW7Nt2VM4Bh+bWVF81eDdM
	 /3yaWw1IfhceXTbRETNpiPHXhetKhg6+9blKfGZ/36tYMgDHkt6st2PtI+nCaRDxOv
	 0dAmdyPBpzxcmi2uOGRTZgAjbqVtPYJxcjQGQItafZV9t9POIgTfOoLASzUq+SQEga
	 7Ki8nYF9sM34TDWRvONzmKcW2kTRfAwzFMhi/dZTL+PGgyJ/oFCX/RO/Wd+QzOsBwx
	 Oit8o3sxeaD78w3yQuoknoVPB8MesTog4eLKN+C4mh+gjnrJL29cURlbZttoJwwbmk
	 XkmEsGkhkYRUA==
Message-ID: <sashiko-outbox-287556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: strip base set-ID bits from named streams
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224165451.2659182-1-foresthhys@163.com>
References: <20261218142114.154851-1-foresthhys@163.com>
 <sashiko-outbox-277941@kernel.org>
 <ee044861-0438-4532-87f5-388d1875ac60@163.com>
 <20261224165451.2659182-1-foresthhys@163.com>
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
Date: Thu, 24 Dec 2026 17:09:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: ntfs_stream_setattr_common() leaves regular-file set-ID
  bits on chown
- [Low] ntfs: commit message misstates S_ISGID preservation in stream
  chmod
--

commit 2c7ed4cf74f6a7af1c696040747aa457d2cfe33e
Author: Forest Huang <foresthhys@163.com>

ntfs: strip base set-ID bits from named streams

This commit strips S_ISUID and S_ISGID when deriving named-stream inode
modes from their base inode and updates ntfs_stream_setattr_common() to
ignore ATTR_KILL_SUID and ATTR_KILL_SGID while preserving base set-ID
bits on ATTR_MODE updates.

> Derive stream modes without SUID or SGID.  When chmod or chown is
> performed through a stream, ignore ATTR_KILL_SUID and ATTR_KILL_SGID
> and merge only the permission bits into the base inode while preserving
> its set-ID bits under the base inode lock.  Stream metadata operations
> can then neither clear nor inject base set-ID bits.

[Severity: Low]
Is this last sentence accurate for chmod on a named stream?

ntfs_stream_setattr_common() forwards ATTR_MODE to notify_change() ->
ntfs_setattr(), where setattr_prepare(), setattr_copy(), and
posix_acl_update_mode() still clear S_ISGID when the caller fails
in_group_or_capable().

Keeping that VFS check is necessary so a non-group owner lacking
CAP_FSETID cannot add S_IXGRP to a non-executable S_ISGID base file
through its stream, so the commit message should be updated to reflect
standard S_ISGID stripping.

[ ... ]

> diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
> index e3e745556ce78..0fb74a7236ffa 100644
> --- a/fs/ntfs/named_stream.c
> +++ b/fs/ntfs/named_stream.c

[ ... ]

> @@ -892,13 +892,8 @@ static int ntfs_stream_setattr_common(const struct m=
nt_idmap *idmap,
>  	struct iattr base_attr =3D *attr;
>  	int err;
> =20
> -	base_attr.ia_valid &=3D ~ATTR_FILE;
> +	base_attr.ia_valid &=3D ~(ATTR_FILE | ATTR_KILL_SUID | ATTR_KILL_SGID);
>  	base_attr.ia_file =3D NULL;
> -	if (base_attr.ia_valid & (ATTR_KILL_SUID | ATTR_KILL_SGID))
> -		base_attr.ia_valid &=3D ~ATTR_MODE;
> -	else if (base_attr.ia_valid & ATTR_MODE)
> -		base_attr.ia_mode =3D (base_attr.ia_mode & ~S_IFMT) |
> -				(base_vi->i_mode & S_IFMT);
> =20
>  	if (attr->ia_valid & ATTR_SIZE) {
>  		err =3D inode_permission(idmap, base_vi, MAY_WRITE);
> @@ -929,6 +924,12 @@ static int ntfs_stream_setattr_common(const struct m=
nt_idmap *idmap,
>  			inode_unlock(base_vi);
>  			goto out;
>  		}
> +		if (base_attr.ia_valid & ATTR_MODE)
> +			base_attr.ia_mode =3D
> +				(base_attr.ia_mode &
> +				 ~(S_IFMT | S_ISUID | S_ISGID)) |
> +				(base_vi->i_mode &
> +				 (S_IFMT | S_ISUID | S_ISGID));
>  		if (base_attr.ia_valid)
>  			err =3D notify_change(idmap, base_dentry, &base_attr,
>  					NULL);

[Severity: High]
Does stripping ATTR_KILL_SUID and ATTR_KILL_SGID here leave S_ISUID and
S_ISGID intact when chown() runs on a named stream of a regular file?

chown_common() evaluates setattr_should_drop_sgid() on the stream inode,
which now returns 0 because S_ISGID was stripped from stream->i_mode, and
ntfs_stream_setattr_common() masks out ATTR_KILL_SUID and ATTR_KILL_SGID
before forwarding ATTR_UID or ATTR_GID to notify_change() on base_dentry.

As a result, chown() on a stream updates the base regular file's owner or
group while keeping its set-ID bits active, violating POSIX chown
semantics and allowing privilege escalation if a CAP_CHOWN process
changes ownership of a user-controlled set-ID file through its stream.

When !S_ISDIR(base_vi->i_mode) and ATTR_UID or ATTR_GID is set without
ATTR_MODE, should this re-add ATTR_KILL_SUID and
setattr_should_drop_sgid(idmap, base_vi) under base_vi's lock?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224165451.2659=
182-1-foresthhys@163.com?part=3D1
