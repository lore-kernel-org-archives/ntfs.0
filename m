Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837512;
	b=QkF4YY8e/h5qpU8xMKRMJqb72mZFNySx9shIRnJzgbs4YZCeOnbzsNuvUVS57eOAc97Z
	 AdqOhV+MxvsN2WUmUbB1RSN0I0GRDXGZP8WYb5obTAqYkUKtjyzS1ALaKcPxUTDnpECYV
	 Rl3UxnDn3hAnFYPgySf323RW5S2fEbIZmtWS6mYbgz2hU3GFSJ0mXDHYyj+UityclyKXb
	 tpqGMOJusj2NiJRMH4TsGpFXccUfkoMwSek8gxJaGuaQdS9R8ZPJMXmGiBxQ7zXzFeHpj
	 rcGcV79PT58dD6qdbOdupvTgOf6auuMHok5vX9kz/xnKZxGGAk4NrKl2oAEsBlhB/TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=abkWydVeQGNp5Eku7idsWUnvXazQhR4mjJEOfFX+Zqc=;
	b=tlnGQD3WOkgy51vo2+VjNOp5xTCvavVV4zpkOCN2V2tiIhg2ZZkLwGzUTT2uN23QJ+QN
	 MEdCbl4pBYW60JPNTLeGc5j+lfhr6MTZqgEFI/5eIa5FN992tEf6upJNdSJ1qpxfNOfTd
	 7ut1ZzUctEPOY6XGy+cnF3EJdPZTcZVnR4WRIR6VxhJGBSsTSc9MoZOh1e5SBVAnOyXsH
	 pPpCJmIQwgvWxSDQxB1mtvmDdFOEk71VPSMSw8V3dgesvbMu4OHbLGCycUOmBrFPuGg69
	 Ygq5pFXZuSkKdQtR0wYd9JoohfjJmy55eO6NqoQBa2OGztnHZsrwWulHFosxj2ApXmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMjY5gJu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3C5606A335
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 07:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMjY5gJu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1086E1F000D9;
	Mon, 21 Dec 2026 07:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797837512;
	bh=abkWydVeQGNp5Eku7idsWUnvXazQhR4mjJEOfFX+Zqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cMjY5gJuB2tqnZl3baFOvtUHisCrRSehcY7A0OkPiMVK5UuV9w9Es2udkfFvjzDZE
	 SrkkrAMlCG+3s+8E2TAPonK5KV+8wTLiRxsylUkkveuGs9AK5JDDQz7gpJ2Sz82SU6
	 06QZeSLnIFeJnQm6ztdBLfwuA3AASjoAa6kBx2aT9uQLPr51STyU1Itlkv8zThDKcz
	 YsZsYAk8eOuxuWK0hRXQQpYfwXZjZ9kZlGVohZ+TpiOprtdIxpRyb9XMAQLdhci86x
	 97E0oMoWhv9n2jG0er5A0ThOpVDOxQbSXnjI8NILAUNmvSCT948LnIQHN4uMo8QMv9
	 eDVV+xnLRxLdQ==
Message-ID: <sashiko-outbox-281076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/9] ntfs: allocate and write a compression block run
 by run
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-b4-ntfs-compress-fix-v5-1-517df975741c@proton.me>
References: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
 <20261221-b4-ntfs-compress-fix-v5-1-517df975741c@proton.me>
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
Date: Mon, 21 Dec 2026 07:18:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: dropped lcnbmp_lock in ntfs_cb_cluster_alloc() causes
  spurious ENOSPC
--

commit 38d0f72a1edcfb068cc3662b6a24813a95554bf9
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate and write a compression block run by run

This commit changes compressed block writes in ntfs_write_cb() to allocate
clusters across multiple runs when free space is fragmented and to submit o=
ne
bio per run.

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 688d13239a8fb..3de81d92b5327 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c

[ ... ]

> @@ -1339,6 +1340,129 @@ static void ntfs_copy_cb(struct page **pages, int=
 pages_per_cb,
>  	}
>  }
> =20
> +/*
> + * ntfs_cb_cluster_alloc - allocate the clusters for a compression block
> + * @vol:	ntfs volume
> + * @vcn:	first vcn of the compression block
> + * @count:	number of clusters needed
> + *
> + * A contiguous request returns a single run, which can be shorter than =
asked
> + * for when the free space is fragmented.  Ask again for the rest until =
@count
> + * clusters are allocated, and return them as one runlist.
> + */
> +static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume =
*vol,
> +						     s64 vcn, s64 count)
> +{
> +	struct runlist_element *rlc, *rl;
> +	s64 got =3D 0;
> +	int n =3D 0;
> +
> +	rlc =3D kvzalloc_objs(*rlc, count + 1, GFP_NOFS);
> +	if (!rlc)
> +		return ERR_PTR(-ENOMEM);
> +
> +	while (got < count) {
> +		rl =3D ntfs_cluster_alloc(vol, vcn + got, count - got, -1,
> +					DATA_ZONE, false, true, true);
> +		if (IS_ERR(rl)) {
> +			if (n && ntfs_cluster_free_from_rl(vol, rlc))
> +				ntfs_error(vol->sb, "Failed to free hot clusters.");
> +			kvfree(rlc);
> +			return rl;
> +		}

[Severity: Medium]
Can dropping vol->lcnbmp_lock between ntfs_cluster_alloc() calls here cause
concurrent compressed writes to fail with spurious -ENOSPC?

ntfs_cluster_alloc() reads vol->free_clusters before taking vol->lcnbmp_lock
and drops the lock after allocating a single run.  On a nearly-full
fragmented volume with, say, 14 free clusters in 2-cluster holes, two
concurrent writers that each need 10 clusters can interleave:

CPU0 (needs 10)                   CPU1 (needs 10)
ntfs_cb_cluster_alloc()           ntfs_cb_cluster_alloc()
  ... claim 4 (free=3D10)
                                    ... claim 4 (free=3D6)
  ntfs_cluster_alloc(count=3D6)       ntfs_cluster_alloc(count=3D6)
    free_clusters =3D 6                 free_clusters =3D 6
    down_write(lcnbmp_lock)
    claim 2 (got=3D6, free=3D4)
    up_write(lcnbmp_lock)
                                      down_write(lcnbmp_lock)
                                      claim 2 (got=3D6, free=3D2)
                                      up_write(lcnbmp_lock)
  ntfs_cluster_alloc(count=3D4)       ntfs_cluster_alloc(count=3D4)
    free_clusters < 4 -> -ENOSPC      free_clusters < 4 -> -ENOSPC

Both writers fail with -ENOSPC and roll back even though 14 clusters were
free and one allocation should have succeeded.  Holding vol->lcnbmp_lock
across the full compression block allocation (or reserving all count cluste=
rs
up front under the lock) would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-co=
mpress-fix-v5-0-517df975741c@proton.me?part=3D1
