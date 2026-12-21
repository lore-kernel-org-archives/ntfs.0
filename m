Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837498;
	b=1zqTpGRVCOMriFCKRtEWPJmfErWkQVaxne8SVxGhBcabA/oUhthVFNI2kQoz+TUFb/MU
	 M4H7U0lcEmwGDAsCeV5QjwBFhn47Ik/TrPQM6PiwvxdDUvY8HZ5wUvcWHHGPEMdHubMgg
	 YyPvPCkw/ZoZsT8S8GE78bkNNqe5b4/9KWqJods1JeIAH+mZIM1Gi2UFmwYqhwHcZ55sW
	 mNUrzeIq1fMQdbzWpq0Q4QMxLWpb9K114jMEoD5w1IDrz0LCcBs1pfZ8btqygb+dE8GRg
	 f3Sgyq0wBdbU0nj8I6F105rRFVQq8rZIeFzU7uKQMdSzvawedS95upOr52034yVRI6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tL/aVSts5CHW2tuXUzFpZhnrGtrGyK0wQ/FuHjGX1/k=;
	b=benx57VnkXqH969k/0bzAB5q2w82dUavKCCczBru3ytwnuKJzEL3T574NYDVW2j1rRUU
	 rEO5dXCZi8Dy7ixeAjpMtlY3LtMjuOxsGju6VDqQDmmZbDagCKwNAxQ9/VEJGNGhJipzC
	 OG0+wLTUFphyYm24kwM9a2Ybbcz33tYf7syUMMyaYrrWyTsWHVyiRHXy/NSAN/OpsXBFw
	 CmqG2C+bevzzJ3ySdj3lCljwd6vsyoPBbXbeTU/7os+6k2gfW9PBjBwnI/6+myPcc8se7
	 czBUdYiZlcsJ6AMMy/hSKpT9+7jHaVV7jcotGUnR0FflaRjvenv3PiFXvqLVKF7kPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQjiFzsJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AC9606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 07:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQjiFzsJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DA11F000D9;
	Mon, 21 Dec 2026 07:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797837497;
	bh=tL/aVSts5CHW2tuXUzFpZhnrGtrGyK0wQ/FuHjGX1/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JQjiFzsJa9pxeNXWL/95vG/s7ReTv57Ox/qmmJEbgVEFaGR4eVQ2847cxKCoZoaay
	 ICa07s+YjgVgXqj7cV3DqlKP5LjuOPjWOsXaO2uvnHb3qg6POKhd1iA1OmnhYWXUCe
	 XpukCeSMPI9f8KEtwBojw+MKIdQCXd5wxvaypyvzOs46wmhbz2iM8shUC8TkUFPEjr
	 rWecwuyQ2QNW92WpIAvd/UW1eNu0oCpqnC8t07eYMeXtC6EuD+t6P9YPIZDObok5Tl
	 gEeG3kVtDN+udidSMDctFLzZf0xmrcu6OYhzY7if5peK1ksoj3q+oFSPH8YWjI4y/f
	 QbSyJgg6N8TTw==
Message-ID: <sashiko-outbox-281075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] ntfs: do not end readdir early when the next
 entry was deleted
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v3-4-4ba8d08cc8ed@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
 <20261221-ntfs-metadata-folio-nofs-v3-4-4ba8d08cc8ed@proton.me>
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
Date: Mon, 21 Dec 2026 07:18:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: ntfs_ie_lookup() leaves parent_pos unset on -ENOENT
--

commit 7200080b45107d22b882be4ae06d66bca9be0e84
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not end readdir early when the next entry was deleted

This commit updates ntfs_readdir() to continue directory iteration when
ntfs_index_lookup() returns -ENOENT after the cached continuation key was
deleted, advancing past INDEX_ENTRY_END with ntfs_index_next() if needed.

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 50e0c6700397a..76a3d40bb8f50 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c
> @@ -833,8 +833,21 @@ static int ntfs_readdir(struct file *file, struct di=
r_context *actor)
>  		err =3D ntfs_index_lookup(private->key,
>  					le16_to_cpu(private->key_length),
>  					ictx);
> -		if (!err) {
> +		if (!err || err =3D=3D -ENOENT) {
>  			next =3D ictx->entry;
> +			/*
> +			 * If the entry was deleted after the previous call,
> +			 * this is the one that followed it, or the end of
> +			 * an index block.
> +			 */
> +			if (next->flags & INDEX_ENTRY_END) {
> +				next =3D ntfs_index_next(next, ictx);
> +				if (IS_ERR_OR_NULL(next)) {
> +					err =3D next ? PTR_ERR(next) : -ENOENT;
> +					goto out;
> +				}
> +			}
> +			err =3D 0;

[Severity: Low]
Does resuming iteration on -ENOENT leave ictx->parent_pos[ictx->pindex]
out of sync with ictx->entry?

Unlike its exact-match and child-descent paths, ntfs_ie_lookup() returns
-ENOENT without setting icx->parent_pos[icx->pindex] =3D item, leaving it
at 0.

On a malformed index node that mixes entries with and without
INDEX_ENTRY_NODE (allowed by ntfs_index_entries_inconsistent()), if
-ENOENT lands at item > 0 and ntfs_index_next() later descends at
k > item, parent_pos is recorded as k - item instead of k.

When ntfs_index_walk_up() ascends back, ntfs_ie_get_by_pos() fetches
entry k - item instead of k, rewinding ntfs_readdir() and emitting
duplicate directory entries.

Setting icx->parent_pos[icx->pindex] =3D item before returning -ENOENT in
ntfs_ie_lookup() would keep the traversal state consistent across all
return paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ntfs-metad=
ata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me?part=3D4
